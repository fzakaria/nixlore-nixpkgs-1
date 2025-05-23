From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencomposite: 1.0.1473 -> 1.0.1521
Date: Fri, 23 May 2025 19:09:25 +0000
Message-ID: <410267.patch.aa443aaccf75@nixpkgs.nixlore.dev>
In-Reply-To: <410267@nixpkgs.nixlore.dev>
References: <410267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410267/commits/aa443aaccf75f4a99c470e048fb744a9e56aa364
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 001b990fa9eacdcec82922c7942baf0aee43094d)
---
 pkgs/by-name/op/opencomposite/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index 96461d4fb867..f8086641cb98 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencomposite";
-  version = "1.0.1473";
+  version = "1.0.1521";
 
   src = fetchFromGitLab {
     owner = "znixian";
     repo = "OpenOVR";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-kwu8eM/rQBcZfs91loh7QAB46a01F9n5Xm1DmMd53MQ=";
+    hash = "sha256-qi1iqlsr0P+Hw63O3ayCBIEGdNtkhl8FCPcs/m0WIzs=";
   };
 
   nativeBuildInputs = [
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
     mkdir -p $out/lib/opencomposite
     cp -r bin/ $out/lib/opencomposite
+    touch $out/lib/opencomposite/bin/version.txt
     runHook postInstall
   '';
 
