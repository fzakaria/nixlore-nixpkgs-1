From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/c2fmzq-server: allow setting bool settings to false
Date: Sun, 14 Jan 2024 17:32:42 +0000
Message-ID: <280981.patch.2fec2de6bc72@nixpkgs.nixlore.dev>
In-Reply-To: <280981@nixpkgs.nixlore.dev>
References: <280981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280981/commits/2fec2de6bc72ab9aae7e8139938c1ead927e0fa5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7247d16af6a32d5bdc176d0be4858be2ad463d1f)
---
 nixos/modules/services/web-apps/c2fmzq-server.nix | 6 +++++-
 nixos/tests/c2fmzq.nix                            | 4 ++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/c2fmzq-server.nix b/nixos/modules/services/web-apps/c2fmzq-server.nix
index 54c4bf1b09ca..87938fe160e1 100644
--- a/nixos/modules/services/web-apps/c2fmzq-server.nix
+++ b/nixos/modules/services/web-apps/c2fmzq-server.nix
@@ -7,7 +7,11 @@ let
 
   argsFormat = {
     type = with lib.types; attrsOf (nullOr (oneOf [ bool int str ]));
-    generate = lib.cli.toGNUCommandLineShell { };
+    generate = lib.cli.toGNUCommandLineShell {
+      mkBool = k: v: [
+        "--${k}=${if v then "true" else "false"}"
+      ];
+    };
   };
 in {
   options.services.c2fmzq-server = {
diff --git a/nixos/tests/c2fmzq.nix b/nixos/tests/c2fmzq.nix
index 59addbde24ed..0dd89f6881dd 100644
--- a/nixos/tests/c2fmzq.nix
+++ b/nixos/tests/c2fmzq.nix
@@ -12,6 +12,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         # make sure multiple freeform options evaluate
         allow-new-accounts = true;
         auto-approve-new-accounts = true;
+        licenses = false;
       };
     };
     environment = {
@@ -74,5 +75,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     with subtest("Test that PWA is served"):
         msg = machine.succeed("curl -sSfL http://localhost:8080")
         assert "c2FmZQ" in msg, f"Could not find 'c2FmZQ' in the output:\n{msg}"
+
+    with subtest("A setting with false value is properly passed"):
+        machine.succeed("systemctl show -p ExecStart --value c2fmzq-server.service | grep -F -- '--licenses=false'");
   '';
 })
