From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writeShellApplication: add `shell` parameter
Date: Wed, 02 Jul 2025 16:13:34 +0000
Message-ID: <421834.patch.b203995b2511@nixpkgs.nixlore.dev>
In-Reply-To: <421834@nixpkgs.nixlore.dev>
References: <421834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421834/commits/b203995b2511fe68bda94ee06cc7437097951445
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to use a shell other than bash because bash drops privileges gained via
SUID but I'd also rather not have to re-implement all the functionality of
writeShellApplication. This makes it possible to simply use any shell you want.
---
 pkgs/build-support/trivial-builders/default.nix | 17 ++++++++++++++++-
 .../test/writeShellApplication.nix              | 12 ++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 05c6cbecc6b5..fbed103ddc4a 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -315,6 +315,21 @@ rec {
         "nounset"
         "pipefail"
       ],
+
+      /*
+        The path to a custom shell binary.
+
+        :::{.note}
+        You probably need to unset `bashOptions`.
+        :::
+        :::{.note}
+        Shellcheck only supports some shell types.
+        :::
+
+        Type: Path
+      */
+      shell ? runtimeShell,
+
       /*
         Extra arguments to pass to `stdenv.mkDerivation`.
 
@@ -346,7 +361,7 @@ rec {
       preferLocalBuild = false;
       text =
         ''
-          #!${runtimeShell}
+          #!${shell}
           ${lib.concatMapStringsSep "\n" (option: "set -o ${option}") bashOptions}
         ''
         + lib.optionalString (runtimeEnv != null) (
diff --git a/pkgs/build-support/trivial-builders/test/writeShellApplication.nix b/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
index fa0750ace950..b30b510bd0a6 100644
--- a/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
+++ b/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
@@ -8,6 +8,7 @@
   linkFarm,
   diffutils,
   hello,
+  ksh,
 }:
 let
   checkShellApplication =
@@ -143,4 +144,15 @@ linkFarm "writeShellApplication-tests" {
     expected = "";
   };
 
+  test-shell-ksh = checkShellApplication rec {
+    name = "test-bash-options-nounset";
+    text = ''
+      head -n1 "$0"
+    '';
+    shell = lib.getExe' ksh "ksh";
+    bashOptions = [ ];
+    expected = ''
+      #!${shell}
+    '';
+  };
 }
