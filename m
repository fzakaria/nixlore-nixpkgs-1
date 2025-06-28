From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/prosody: Integrate go-sendxmpp into test
Date: Sat, 28 Jun 2025 09:46:08 +0000
Message-ID: <420727.patch.45c301474d99@nixpkgs.nixlore.dev>
In-Reply-To: <420727@nixpkgs.nixlore.dev>
References: <420727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420727/commits/45c301474d992fe67d3ddb0884479214da1056f8
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xmpp/prosody.nix | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/xmpp/prosody.nix b/nixos/tests/xmpp/prosody.nix
index 50df32f49601..b4ee128a050d 100644
--- a/nixos/tests/xmpp/prosody.nix
+++ b/nixos/tests/xmpp/prosody.nix
@@ -3,7 +3,7 @@ let
     pkgs:
     pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
       openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -days 365 \
-        -subj '/C=GB/CN=example.com' -addext "subjectAltName = DNS:example.com,DNS:uploads.example.com,DNS:conference.example.com"
+        -subj '/C=GB/CN=example.com/CN=uploads.example.com/CN=conference.example.com' -addext "subjectAltName = DNS:example.com,DNS:uploads.example.com,DNS:conference.example.com"
       mkdir -p $out
       cp key.pem cert.pem $out
     '';
@@ -32,7 +32,18 @@ in
 import ../make-test-python.nix {
   name = "prosody";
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
       {
         nodes,
         pkgs,
@@ -93,7 +104,18 @@ import ../make-test-python.nix {
     server.succeed('prosodyctl status | grep "Prosody is running"')
 
     server.succeed("create-prosody-users")
-    client.succeed("send-message")
+
+    for machine in client_a, client_b:
+      machine.systemctl("start network-online.target")
+      machine.wait_for_unit("network-online.target")
+
+    client_a.wait_for_unit("go-sendxmpp-listen")
+    client_b.succeed("send-message")
+
+    client_a.wait_until_succeeds(
+      "journalctl -o cat -u go-sendxmpp-listen.service | grep 'cthon98@example.com: Hello, this is dog.'"
+    )
+
     server.succeed("delete-prosody-users")
   '';
 }
