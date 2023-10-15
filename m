From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] janet: add passthru.tests.run
Date: Sun, 15 Oct 2023 03:05:11 +0000
Message-ID: <261147.patch.e339051bfee3@nixpkgs.nixlore.dev>
In-Reply-To: <261147@nixpkgs.nixlore.dev>
References: <261147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261147/commits/e339051bfee3abfc66384d3e1257ccd3e787cf2d
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 .../interpreters/janet/default.nix            | 34 +++++++++++++++----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
index e46a2330d14b..9767b6a2639f 100644
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -1,13 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, nix-update-script }:
-
-stdenv.mkDerivation rec {
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, nix-update-script
+, runCommand
+}:
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "janet";
   version = "1.32.0";
 
   src = fetchFromGitHub {
     owner = "janet-lang";
-    repo = pname;
-    rev = "v${version}";
+    repo = "janet";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-mdcaYRzoH+eAiVm5F54C2xU8iqNdxWFFufFg4/WbpTA=";
   };
 
@@ -29,7 +36,20 @@ stdenv.mkDerivation rec {
     $out/bin/janet -e '(+ 1 2 3)'
   '';
 
-  passthru.updateScript = nix-update-script {};
+  passthru = {
+    tests.run = runCommand "janet-test-run" {
+      nativeBuildInputs = [finalAttrs.finalPackage];
+    } ''
+      echo "(+ 1 2 3)" | janet | tail -n 1 > arithmeticTest.txt;
+      diff -U3 --color=auto <(cat arithmeticTest.txt) <(echo "6");
+
+      echo "(print \"Hello, World!\")" | janet | tail -n 2 > ioTest.txt;
+      diff -U3 --color=auto <(cat ioTest.txt) <(echo -e "Hello, World!\nnil");
+
+      touch $out;
+    '';
+    updateScript = nix-update-script {};
+  };
 
   meta = with lib; {
     description = "Janet programming language";
@@ -38,4 +58,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ andrewchambers peterhoeg ];
     platforms = platforms.all;
   };
-}
+})
