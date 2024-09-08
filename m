From: "Anders Johan Jamtli" <anders@jamtli.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minio: add certificatesDir option
Date: Sun, 08 Sep 2024 05:00:49 +0000
Message-ID: <340441.patch.e5624846c3a5@nixpkgs.nixlore.dev>
In-Reply-To: <340441@nixpkgs.nixlore.dev>
References: <340441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340441/commits/e5624846c3a59481cfad7a0044be3e19740d470d
X-GitHub-Login: ajamtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/minio.nix |  8 +++-
 nixos/tests/minio.nix                        | 43 +++++++++++++++++++-
 2 files changed, 49 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
index 4ddd90bfa3ed..a3e1750d41be 100644
--- a/nixos/modules/services/web-servers/minio.nix
+++ b/nixos/modules/services/web-servers/minio.nix
@@ -40,6 +40,12 @@ in
       description = "The config directory, for the access keys and other settings.";
     };
 
+    certificatesDir = mkOption {
+      default = "/var/lib/minio/certs";
+      type = types.path;
+      description = "The directory where TLS certificates are stored.";
+    };
+
     accessKey = mkOption {
       default = "";
       type = types.str;
@@ -102,7 +108,7 @@ in
         after = [ "network-online.target" ];
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
-          ExecStart = "${cfg.package}/bin/minio server --json --address ${cfg.listenAddress} --console-address ${cfg.consoleAddress} --config-dir=${cfg.configDir} ${toString cfg.dataDir}";
+          ExecStart = "${cfg.package}/bin/minio server --json --address ${cfg.listenAddress} --console-address ${cfg.consoleAddress} --config-dir=${cfg.configDir} --certs-dir=${cfg.certificatesDir} ${toString cfg.dataDir}";
           Type = "simple";
           User = "minio";
           Group = "minio";
diff --git a/nixos/tests/minio.nix b/nixos/tests/minio.nix
index 67eb0cd88440..4f04238d8df1 100644
--- a/nixos/tests/minio.nix
+++ b/nixos/tests/minio.nix
@@ -1,16 +1,35 @@
 import ./make-test-python.nix ({ pkgs, ... }:
   let
+    tls-cert =
+      pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
+        openssl req \
+          -x509 -newkey rsa:4096 -sha256 -days 365 \
+          -nodes -out cert.pem -keyout key.pem \
+          -subj '/CN=minio' -addext "subjectAltName=DNS:localhost"
+
+        mkdir -p $out
+        cp key.pem cert.pem $out
+      '';
+
     accessKey = "BKIKJAA5BMMU2RHO6IBB";
     secretKey = "V7f1CwQqAcwo80UEIJEjc5gVQUSSx5ohQ9GSrr12";
     minioPythonScript = pkgs.writeScript "minio-test.py" ''
       #! ${pkgs.python3.withPackages(ps: [ ps.minio ])}/bin/python
       import io
       import os
+      import sys
       from minio import Minio
+
+      if len(sys.argv) > 1 and sys.argv[1] == 'tls':
+        tls = True
+      else:
+        tls = False
+
       minioClient = Minio('localhost:9000',
                     access_key='${accessKey}',
                     secret_key='${secretKey}',
-                    secure=False)
+                    secure=tls,
+                    cert_check=False)
       sio = io.BytesIO()
       sio.write(b'Test from Python')
       sio.seek(0, os.SEEK_END)
@@ -56,6 +75,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
       machine.wait_for_unit("multi-user.target")
       machine.copy_from_host("${credsFull}", "${rootCredentialsFile}")
 
+      # Test non-TLS server
       machine.wait_for_unit("minio.service")
       machine.wait_for_open_port(9000)
 
@@ -67,6 +87,27 @@ import ./make-test-python.nix ({ pkgs, ... }:
       machine.succeed("${minioPythonScript}")
       assert "test-bucket" in machine.succeed("mc ls minio")
       assert "Test from Python" in machine.succeed("mc cat minio/test-bucket/test.txt")
+      machine.succeed("mc rb --force minio/test-bucket")
+      machine.systemctl("stop minio.service")
+
+      # Test TLS server
+      machine.copy_from_host("${tls-cert}/cert.pem", "/var/lib/minio/certs/public.crt")
+      machine.copy_from_host("${tls-cert}/key.pem", "/var/lib/minio/certs/private.key")
+
+      machine.systemctl("start minio.service")
+      machine.wait_for_unit("minio.service")
+      machine.wait_for_open_port(9000)
+
+      # Create a test bucket on the server
+      machine.succeed(
+          "mc config host add minio https://localhost:9000 ${accessKey} ${secretKey} --api s3v4"
+      )
+      machine.succeed("mc --insecure mb minio/test-bucket")
+      machine.succeed("${minioPythonScript} tls")
+      assert "test-bucket" in machine.succeed("mc --insecure ls minio")
+      assert "Test from Python" in machine.succeed("mc --insecure cat minio/test-bucket/test.txt")
+      machine.succeed("mc --insecure rb --force minio/test-bucket")
+
       machine.shutdown()
     '';
   })
