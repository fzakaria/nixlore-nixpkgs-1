From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_049/100]_nixos/tests/akkoma:_re=E2=80=90write_end?= =?utf-8?q?=E2=80=90to=E2=80=90end_test?=
Date: Thu, 20 Mar 2025 00:07:32 +0000
Message-ID: <391408.patch.42b144ec7ece@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/42b144ec7ece545a20813de5ea0c37caa0ea9f0a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test now checks federation between two Akkoma instances.

(cherry picked from commit 73e68329f49a50e401c18f2a7cef8a0af37e5116)
---
 nixos/tests/akkoma.nix    | 354 ++++++++++++++++++++++++--------------
 nixos/tests/all-tests.nix |  10 +-
 2 files changed, 233 insertions(+), 131 deletions(-)

diff --git a/nixos/tests/akkoma.nix b/nixos/tests/akkoma.nix
index 1673d13e72ce..743e591ec039 100644
--- a/nixos/tests/akkoma.nix
+++ b/nixos/tests/akkoma.nix
@@ -1,149 +1,245 @@
-/*
-  End-to-end test for Akkoma.
-
-  Based in part on nixos/tests/pleroma.
-
-  TODO: Test federation.
-*/
-import ./make-test-python.nix (
-  {
-    pkgs,
-    package ? pkgs.akkoma,
-    confined ? false,
-    ...
-  }:
-  let
-    userPassword = "4LKOrGo8SgbPm1a6NclVU5Wb";
-
-    provisionUser = pkgs.writers.writeBashBin "provisionUser" ''
-      set -eu -o errtrace -o pipefail
-
-      pleroma_ctl user new jamy jamy@nixos.test --password '${userPassword}' --moderator --admin -y
-    '';
+# end‐to‐end test for Akkoma
+{
+  lib,
+  pkgs,
+  confined ? false,
+  ...
+}:
+let
+  inherit ((pkgs.formats.elixirConf { }).lib) mkRaw;
+
+  package = pkgs.akkoma;
+
+  tlsCert =
+    names:
+    pkgs.runCommand "certificates-${lib.head names}"
+      {
+        nativeBuildInputs = with pkgs; [ openssl ];
+      }
+      ''
+        mkdir -p $out
+        openssl req -x509 \
+          -subj '/CN=${lib.head names}/' -days 49710 \
+          -addext 'subjectAltName = ${lib.concatStringsSep ", " (map (name: "DNS:${name}") names)}' \
+          -keyout "$out/key.pem" -newkey ed25519 \
+          -out "$out/cert.pem" -noenc
+      '';
 
-    tlsCert =
-      pkgs.runCommand "selfSignedCerts"
-        {
-          nativeBuildInputs = with pkgs; [ openssl ];
-        }
-        ''
-          mkdir -p $out
-          openssl req -x509 \
-            -subj '/CN=akkoma.nixos.test/' -days 49710 \
-            -addext 'subjectAltName = DNS:akkoma.nixos.test' \
-            -keyout "$out/key.pem" -newkey ed25519 \
-            -out "$out/cert.pem" -noenc
-        '';
-
-    sendToot = pkgs.writers.writeBashBin "sendToot" ''
-      set -eu -o errtrace -o pipefail
-
-      export REQUESTS_CA_BUNDLE="/etc/ssl/certs/ca-certificates.crt"
-
-      ${pkgs.toot}/bin/toot login_cli -i "akkoma.nixos.test" -e "jamy@nixos.test" -p '${userPassword}'
-      ${pkgs.toot}/bin/toot post "hello world Jamy here"
-      ${pkgs.toot}/bin/toot timeline -1 | grep -F -q "hello world Jamy here"
-
-      # Test file upload
-      echo "y" | ${pkgs.toot}/bin/toot upload <(dd if=/dev/zero bs=1024 count=1024 status=none) \
-        | grep -F -q "https://akkoma.nixos.test:443/media"
-    '';
+  tlsCertA = tlsCert [
+    "akkoma-a.nixos.test"
+    "media.akkoma-a.nixos.test"
+  ];
+
+  tlsCertB = tlsCert [
+    "akkoma-b.nixos.test"
+    "media.akkoma-b.nixos.test"
+  ];
 
-    checkFe = pkgs.writers.writeBashBin "checkFe" ''
-      set -eu -o errtrace -o pipefail
+  testMedia = pkgs.runCommand "blank.png" { nativeBuildInputs = with pkgs; [ imagemagick ]; } ''
+    magick -size 640x480 canvas:transparent "PNG8:$out"
+  '';
 
+  checkFe = pkgs.writeShellApplication {
+    name = "checkFe";
+    runtimeInputs = with pkgs; [ curl ];
+    text = ''
       paths=( / /static/{config,styles}.json /pleroma/admin/ )
 
       for path in "''${paths[@]}"; do
         diff \
-          <(${pkgs.curl}/bin/curl -f -S -s -o /dev/null -w '%{response_code}' "https://akkoma.nixos.test$path") \
+          <(curl -f -S -s -o /dev/null -w '%{response_code}' "https://$1$path") \
           <(echo -n 200)
       done
     '';
+  };
+
+  commonConfig =
+    { nodes, ... }:
+    {
+      security.pki.certificateFiles = [
+        "${tlsCertA}/cert.pem"
+        "${tlsCertB}/cert.pem"
+      ];
+
+      networking.extraHosts = ''
+        ${nodes.akkoma-a.networking.primaryIPAddress} akkoma-a.nixos.test media.akkoma-a.nixos.test
+        ${nodes.akkoma-b.networking.primaryIPAddress} akkoma-b.nixos.test media.akkoma-b.nixos.test
+        ${nodes.client-a.networking.primaryIPAddress} client-a.nixos.test
+        ${nodes.client-b.networking.primaryIPAddress} client-b.nixos.test
+      '';
+    };
 
-    hosts = nodes: ''
-      ${nodes.akkoma.networking.primaryIPAddress} akkoma.nixos.test
-      ${nodes.client.networking.primaryIPAddress} client.nixos.test
-    '';
-  in
-  {
-    name = "akkoma";
-    nodes = {
-      client =
-        {
-          nodes,
-          pkgs,
-          config,
-          ...
-        }:
-        {
-          security.pki.certificateFiles = [ "${tlsCert}/cert.pem" ];
-          networking.extraHosts = hosts nodes;
+  clientConfig =
+    { pkgs, ... }:
+    {
+      environment = {
+        sessionVariables = {
+          REQUESTS_CA_BUNDLE = "/etc/ssl/certs/ca-certificates.crt";
         };
+        systemPackages = with pkgs; [ toot ];
+      };
+    };
 
-      akkoma =
-        {
-          nodes,
-          pkgs,
-          config,
-          ...
-        }:
-        {
-          networking.extraHosts = hosts nodes;
-          networking.firewall.allowedTCPPorts = [ 443 ];
-          environment.systemPackages = with pkgs; [ provisionUser ];
-          systemd.services.akkoma.confinement.enable = confined;
-
-          services.akkoma = {
-            enable = true;
-            package = package;
-            config = {
-              ":pleroma" = {
-                ":instance" = {
-                  name = "NixOS test Akkoma server";
-                  description = "NixOS test Akkoma server";
-                  email = "akkoma@nixos.test";
-                  notify_email = "akkoma@nixos.test";
-                  registration_open = true;
-                };
-
-                ":media_proxy" = {
-                  enabled = false;
-                };
-
-                "Pleroma.Web.Endpoint" = {
-                  url.host = "akkoma.nixos.test";
-                };
-                "Pleroma.Upload" = {
-                  base_url = "https://akkoma.nixos.test:443/media/";
-                };
-              };
+  serverConfig =
+    { config, pkgs, ... }:
+    {
+      networking = {
+        domain = "nixos.test";
+        firewall.allowedTCPPorts = [ 443 ];
+      };
+
+      systemd.services.akkoma.confinement.enable = confined;
+
+      services.akkoma = {
+        enable = true;
+        inherit package;
+        config = {
+          ":pleroma" = {
+            ":instance" = {
+              name = "NixOS test Akkoma server";
+              description = "NixOS test Akkoma server";
+              email = "akkoma@nixos.test";
+              notify_email = "akkoma@nixos.test";
+              registration_open = true;
             };
 
-            nginx = {
-              addSSL = true;
-              sslCertificate = "${tlsCert}/cert.pem";
-              sslCertificateKey = "${tlsCert}/key.pem";
+            ":media_proxy" = {
+              enabled = false;
             };
-          };
 
-          services.nginx.enable = true;
-          services.postgresql.enable = true;
+            "Pleroma.Web.Endpoint" = {
+              url.host = config.networking.fqdn;
+            };
+
+            "Pleroma.Upload" = {
+              base_url = "https://media.${config.networking.fqdn}/media/";
+            };
+
+            # disable certificate verification until we figure out how to
+            # supply our own certificates
+            ":http".adapter.pools = mkRaw "%{default: [conn_opts: [transport_opts: [verify: :verify_none]]]}";
+          };
         };
+
+        nginx.addSSL = true;
+      };
+
+      services.nginx.enable = true;
+      services.postgresql.enable = true;
     };
+in
+{
+  name = "akkoma";
+  nodes = {
+    client-a =
+      { ... }:
+      {
+        imports = [
+          clientConfig
+          commonConfig
+        ];
+      };
+
+    client-b =
+      { ... }:
+      {
+        imports = [
+          clientConfig
+          commonConfig
+        ];
+      };
+
+    akkoma-a =
+      { ... }:
+      {
+        imports = [
+          commonConfig
+          serverConfig
+        ];
+
+        services.akkoma.nginx = {
+          sslCertificate = "${tlsCertA}/cert.pem";
+          sslCertificateKey = "${tlsCertA}/key.pem";
+        };
+      };
+
+    akkoma-b =
+      { ... }:
+      {
+        imports = [
+          commonConfig
+          serverConfig
+        ];
+
+        services.akkoma.nginx = {
+          sslCertificate = "${tlsCertB}/cert.pem";
+          sslCertificateKey = "${tlsCertB}/key.pem";
+        };
+      };
+  };
 
-    testScript =
-      { nodes, ... }:
-      ''
-        start_all()
-        akkoma.wait_for_unit('akkoma-initdb.service')
-        akkoma.systemctl('restart akkoma-initdb.service')  # test repeated initialisation
-        akkoma.wait_for_unit('akkoma.service')
-        akkoma.wait_for_file('/run/akkoma/socket');
-        akkoma.succeed('${provisionUser}/bin/provisionUser')
-        akkoma.wait_for_unit('nginx.service')
-        client.succeed('${sendToot}/bin/sendToot')
-        client.succeed('${checkFe}/bin/checkFe')
-      '';
-  }
-)
+  testScript = ''
+    import json
+    import random
+    import string
+    from shlex import quote
+
+    def randomString(len):
+      return "".join(random.choice(string.ascii_letters + string.digits) for _ in range(len))
+
+    def registerUser(user, password):
+      return 'pleroma_ctl user new {0} {0}@nixos.test --password {1} -y'.format(
+        quote(user), quote(password))
+
+    def loginUser(instance, user, password):
+      return 'toot login_cli -i {}.nixos.test -e {}@nixos.test -p {}'.format(
+        quote(instance), quote(user), quote(password))
+
+    userAName = randomString(11)
+    userBName = randomString(11)
+    userAPassword = randomString(22)
+    userBPassword = randomString(22)
+
+    testMessage = randomString(22)
+    testMedia = '${testMedia}'
+
+    start_all()
+    akkoma_a.wait_for_unit('akkoma-initdb.service')
+    akkoma_b.wait_for_unit('akkoma-initdb.service')
+
+    # test repeated initialisation
+    akkoma_a.systemctl('restart akkoma-initdb.service')
+
+    akkoma_a.wait_for_unit('akkoma.service')
+    akkoma_b.wait_for_unit('akkoma.service')
+    akkoma_a.wait_for_file('/run/akkoma/socket');
+    akkoma_b.wait_for_file('/run/akkoma/socket');
+
+    akkoma_a.succeed(registerUser(userAName, userAPassword))
+    akkoma_b.succeed(registerUser(userBName, userBPassword))
+
+    akkoma_a.wait_for_unit('nginx.service')
+    akkoma_b.wait_for_unit('nginx.service')
+
+    client_a.succeed(loginUser('akkoma-a', userAName, userAPassword))
+    client_b.succeed(loginUser('akkoma-b', userBName, userBPassword))
+
+    client_b.succeed('toot follow {}@akkoma-a.nixos.test'.format(userAName))
+    client_a.wait_until_succeeds('toot followers | grep -F -q {}'.format(quote(userBName)))
+
+    client_a.succeed('toot post {} --media {} --description "nothing to see here"'.format(
+      quote(testMessage), quote(testMedia)))
+
+    # verify test message
+    status = json.loads(client_b.wait_until_succeeds(
+      'toot status --json "$(toot timeline -1 | grep -E -o \'^ID [^ ]+\' | cut -d \' \' -f 2)"'))
+    assert status['content'] == testMessage
+
+    # compare attachment to original
+    client_b.succeed('cmp {} <(curl -f -S -s {})'.format(quote(testMedia),
+      quote(status['media_attachments'][0]['url'])))
+
+    client_a.succeed('${lib.getExe checkFe} akkoma-a.nixos.test')
+    client_b.succeed('${lib.getExe checkFe} akkoma-b.nixos.test')
+  '';
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b727e0947cb4..18b4dd39e46a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -112,8 +112,14 @@ in {
   agate = runTest ./web-servers/agate.nix;
   agda = handleTest ./agda.nix {};
   airsonic = handleTest ./airsonic.nix {};
-  akkoma = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix {};
-  akkoma-confined = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix { confined = true; };
+  akkoma = runTestOn [ "x86_64-linux" "aarch64-linux" ] {
+    imports = [ ./akkoma.nix ];
+    _module.args.confined = false;
+  };
+  akkoma-confined = runTestOn [ "x86_64-linux" "aarch64-linux" ] {
+    imports = [ ./akkoma.nix ];
+    _module.args.confined = true;
+  };
   alice-lg = handleTest ./alice-lg.nix {};
   alloy = handleTest ./alloy.nix {};
   allTerminfo = handleTest ./all-terminfo.nix {};
