From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] almo: 0.9.5-alpha -> 0.9.6-alpha Changelog: https://github.com/abap34/almo/releases/tag/v0.9.6-alpha Diff: https://github.com/abap34/almo/compare/v0.9.5-alpha...v0.9.6-alpha
Date: Sat, 11 Jan 2025 07:58:52 +0000
Message-ID: <372857.patch.2097821a0045@nixpkgs.nixlore.dev>
In-Reply-To: <372857@nixpkgs.nixlore.dev>
References: <372857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372857/commits/2097821a004529fac8e8562dc5469b18db2d53da
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/almo/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/al/almo/package.nix b/pkgs/by-name/al/almo/package.nix
index 6c7e2c516ff1..b9b9480d9ea1 100644
--- a/pkgs/by-name/al/almo/package.nix
+++ b/pkgs/by-name/al/almo/package.nix
@@ -5,18 +5,15 @@
   gcc,
   python312Packages,
 }:
-let
-  version = "0.9.5-alpha";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "almo";
-  inherit version;
+  version = "0.9.6-alpha";
 
   src = fetchFromGitHub {
     owner = "abap34";
     repo = "almo";
-    tag = "v${version}";
-    sha256 = "sha256-Cz+XDJmdp+utzwm1c7ThTNS6kfNF6r4B16tnGQSCVMc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eNigZUeUz6ZjQsn+0S6+Orv0WoLbqGgoA3+wG5ZcSBI=";
   };
 
   buildInputs = [
@@ -45,7 +42,8 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     homepage = "https://github.com/abap34/almo";
+    changelog = "https://github.com/abap34/almo/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ momeemt ];
     mainProgram = "almo";
   };
-}
+})
