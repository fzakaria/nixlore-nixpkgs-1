From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] FIXUP: nixos/quickwit: Cleanups
Date: Mon, 29 Apr 2024 18:45:19 +0000
Message-ID: <307808.patch.e6e1f087ce12@nixpkgs.nixlore.dev>
In-Reply-To: <307808@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808/commits/e6e1f087ce12065e44ed3b87b50784e6f9bcc2f9
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/quickwit.nix | 22 +++++++++++++++++++---
 nixos/tests/quickwit.nix                   |  5 -----
 2 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
index 3f88b0291dea..7c8a49306c6f 100644
--- a/nixos/modules/services/search/quickwit.nix
+++ b/nixos/modules/services/search/quickwit.nix
@@ -22,21 +22,37 @@ in
     };
 
     settings = mkOption {
-      description = "Quickwit settings.";
+      description = "Quickwit node configuration, see <https://quickwit.io/docs/configuration/node-config>";
+      default = { };
       type = types.submodule {
         freeformType = settingsFormat.type;
 
         options = {
+
+          version = mkOption {
+            type = types.str;
+            default = "0.7";
+            description = "Config file version.";
+          };
+
           listen_address = mkOption {
             type = types.str;
             default = "127.0.0.1";
-            description = "Address to listen on.";
+            description = "The IP address or hostname that Quickwit service binds to for starting REST and GRPC server and connecting this node to other nodes.";
+          };
+
+          rest = {
+            listen_port = mkOption {
+              type = types.port;
+              default = 7280;
+              description = "The port on which the REST API listens for HTTP traffic.";
+            };
           };
 
           data_dir = mkOption {
             type = types.path;
             default = "/var/lib/quickwit";
-            description = "Path to the directory where Quickwit will store its data.";
+            description = "Path to directory where data (tmp data, splits kept for caching purpose) is persisted. This is mostly used in indexing.";
           };
 
         };
diff --git a/nixos/tests/quickwit.nix b/nixos/tests/quickwit.nix
index 15a98159931d..eb059b86e284 100644
--- a/nixos/tests/quickwit.nix
+++ b/nixos/tests/quickwit.nix
@@ -5,11 +5,6 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     services.quickwit = {
       enable = true;
       settings = {
-        version = "0.7";
-        listen_address = "127.0.0.1";
-        rest = {
-          listen_port = 7280;
-        };
       };
     };
   };
