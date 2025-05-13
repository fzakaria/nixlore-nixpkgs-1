From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/34] vtsls: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:28 +0000
Message-ID: <406679.patch.50933124ae6a@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/50933124ae6a824c1cdcf50b841964d8baf9c895
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtsls/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
index a86289d68745..a16ffb20f370 100644
--- a/pkgs/by-name/vt/vtsls/package.nix
+++ b/pkgs/by-name/vt/vtsls/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nodejs_22,
   gitMinimal,
+  gitSetupHook,
   pnpm_8,
   nix-update-script,
 }:
@@ -15,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "yioneko";
     repo = "vtsls";
-    rev = "server-v${finalAttrs.version}";
+    tag = "server-v${finalAttrs.version}";
     hash = "sha256-Ng+aOBnxFRbMjoUy6+DvIk2yVpvJT+AMsbvDb+IlYpY=";
     fetchSubmodules = true;
   };
@@ -23,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs_22
     # patches are applied with git during build
+    gitSetupHook
     gitMinimal
     pnpm_8.configHook
   ];
@@ -50,10 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    # During build vtsls needs a working git installation.
-    git config --global user.name nixbld
-    git config --global user.email nixbld@example.com
-
     # during build this sha is used as a marker to skip applying patches and
     # copying files, which doesn't matter in this case
     echo "dummysha" > ./packages/service/HEAD
