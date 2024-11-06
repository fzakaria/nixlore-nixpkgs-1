From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quickder: pin pyparsing to 3.1.2
Date: Wed, 06 Nov 2024 00:28:37 +0000
Message-ID: <353936.patch.a26b3a3bc27a@nixpkgs.nixlore.dev>
In-Reply-To: <353936@nixpkgs.nixlore.dev>
References: <353936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353936/commits/a26b3a3bc27a3e05e9cf0e78f1038539ae1b95f3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickder/package.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quickder/package.nix b/pkgs/by-name/qu/quickder/package.nix
index 4e66ebf5f360..981fa635a30b 100644
--- a/pkgs/by-name/qu/quickder/package.nix
+++ b/pkgs/by-name/qu/quickder/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchFromGitHub,
   fetchFromGitLab,
   python3,
   cmake,
@@ -12,6 +13,26 @@
   ensureNewerSourcesForZipFilesHook,
 }:
 
+let
+  python =
+    let
+      packageOverrides = self: super: {
+        pyparsing = super.pyparsing.overridePythonAttrs (old: rec {
+          version = "3.1.2";
+          src = fetchFromGitHub {
+            owner = "pyparsing";
+            repo = "pyparsing";
+            rev = "refs/tags/${version}";
+            hash = "sha256-0B8DjO4kLgvt4sYsk8CZI+5icdKy73XE2tWeqVLqO5A=";
+          };
+        });
+      };
+    in
+    python3.override {
+      inherit packageOverrides;
+      self = python;
+    };
+in
 stdenv.mkDerivation rec {
   pname = "quickder";
   version = "1.7.1";
@@ -33,7 +54,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     arpa2cm
     arpa2common
-    (python3.withPackages (
+    (python.withPackages (
       ps: with ps; [
         asn1ate
         colored
