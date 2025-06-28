From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/ejabberd: Integrate go-sendxmpp into test
Date: Sat, 28 Jun 2025 09:46:07 +0000
Message-ID: <420727.patch.3676048fb8c1@nixpkgs.nixlore.dev>
In-Reply-To: <420727@nixpkgs.nixlore.dev>
References: <420727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420727/commits/3676048fb8c153964e2f57ef7024fa4b70e84026
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xmpp/ejabberd.nix           | 29 ++++++++++++++++++++++---
 nixos/tests/xmpp/go-sendxmpp-listen.nix | 22 +++++++++++++++++++
 2 files changed, 48 insertions(+), 3 deletions(-)
 create mode 100644 nixos/tests/xmpp/go-sendxmpp-listen.nix

diff --git a/nixos/tests/xmpp/ejabberd.nix b/nixos/tests/xmpp/ejabberd.nix
index 2172ae54bc91..10b52bdf28a2 100644
--- a/nixos/tests/xmpp/ejabberd.nix
+++ b/nixos/tests/xmpp/ejabberd.nix
@@ -2,7 +2,7 @@ let
   cert =
     pkgs:
     pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
-      openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -subj '/CN=example.com/CN=muc.example.com/CN=matrix.example.com' -days 36500
+      openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -subj '/CN=example.com/CN=muc.example.com/CN=matrix.example.com' -addext "subjectAltName = DNS:example.com,DNS:muc.example.com,DNS:matrix.example.com" -days 36500
       mkdir -p $out
       cp key.pem cert.pem $out
     '';
@@ -14,7 +14,18 @@ in
     maintainers = [ ];
   };
   nodes = {
-    client =
+    client-a =
+      { nodes, pkgs, ... }:
+      {
+        security.pki.certificateFiles = [ "${cert pkgs}/cert.pem" ];
+        networking.extraHosts = ''
+          ${nodes.server.networking.primaryIPAddress} example.com
+        '';
+
+        imports = [ ./go-sendxmpp-listen.nix ];
+      };
+
+    client-b =
       { nodes, pkgs, ... }:
       {
         security.pki.certificateFiles = [ "${cert pkgs}/cert.pem" ];
@@ -28,6 +39,7 @@ in
           })
         ];
       };
+
     server =
       { config, pkgs, ... }:
       {
@@ -310,7 +322,18 @@ in
           ejabberd_prefix + "register cthon98 example.com nothunter2",
       )
       server.fail(ejabberd_prefix + "register asdf wrong.domain")
-      client.succeed("send-message")
+
+      for machine in client_a, client_b:
+        machine.systemctl("start network-online.target")
+        machine.wait_for_unit("network-online.target")
+
+      client_a.wait_for_unit("go-sendxmpp-listen")
+      client_b.succeed("send-message")
+
+      client_a.wait_until_succeeds(
+        "journalctl -o cat -u go-sendxmpp-listen.service | grep 'cthon98@example.com: Hello, this is dog.'"
+      )
+
       server.succeed(
           ejabberd_prefix + "unregister cthon98 example.com",
           ejabberd_prefix + "unregister azurediamond example.com",
diff --git a/nixos/tests/xmpp/go-sendxmpp-listen.nix b/nixos/tests/xmpp/go-sendxmpp-listen.nix
new file mode 100644
index 000000000000..96ca71ba8159
--- /dev/null
+++ b/nixos/tests/xmpp/go-sendxmpp-listen.nix
@@ -0,0 +1,22 @@
+{ lib, pkgs, ... }:
+
+{
+  systemd.services.go-sendxmpp-listen = {
+    after = [ "network-online.target" ];
+    requires = [ "network-online.target" ];
+    wantedBy = [ "multi-user.target" ];
+
+    serviceConfig = {
+      ExecStart = ''
+        ${lib.getExe pkgs.go-sendxmpp} --username azurediamond@example.com --password hunter2 --listen
+      '';
+      Environment = [
+        "HOME=/var/lib/go-sendxmpp/"
+      ];
+      DynamicUser = true;
+      Restart = "on-failure";
+      RestartSec = "5s";
+      StateDirectory = "go-sendxmpp";
+    };
+  };
+}
