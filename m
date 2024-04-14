From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apksigner: mark broken on darwin
Date: Sun, 14 Apr 2024 07:17:24 +0000
Message-ID: <303974.patch.dcfbd5883c42@nixpkgs.nixlore.dev>
In-Reply-To: <303974@nixpkgs.nixlore.dev>
References: <303974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303974/commits/dcfbd5883c42cd5943730aa236b175ec27f02d28
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/apksigcopier/default.nix | 7 ++++++-
 pkgs/development/tools/apksigner/default.nix    | 1 +
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/apksigcopier/default.nix b/pkgs/development/tools/apksigcopier/default.nix
index 1262c9eaaa75..9d59beb3c799 100644
--- a/pkgs/development/tools/apksigcopier/default.nix
+++ b/pkgs/development/tools/apksigcopier/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , apksigner
 , bash
 , fetchFromGitHub
@@ -23,11 +24,14 @@ python3.pkgs.buildPythonApplication rec {
     pandoc
   ];
 
+  disallowedRequisites = [ pandoc ];
+
   propagatedBuildInputs = with python3.pkgs; [
     click
   ];
 
-  makeWrapperArgs = [
+  # due to apksigner being (as of this writing) broken on macOS
+  makeWrapperArgs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform apksigner) [
     "--prefix"
     "PATH"
     ":"
@@ -72,5 +76,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/obfusk/apksigcopier";
     license = with licenses; [ gpl3Plus ];
     maintainers = with maintainers; [ obfusk ];
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/tools/apksigner/default.nix b/pkgs/development/tools/apksigner/default.nix
index 7b2017c4d9da..7ace4bbd1653 100644
--- a/pkgs/development/tools/apksigner/default.nix
+++ b/pkgs/development/tools/apksigner/default.nix
@@ -91,5 +91,6 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ linsui ];
     platforms = platforms.unix;
+    badPlatforms = platforms.darwin;
   };
 }
