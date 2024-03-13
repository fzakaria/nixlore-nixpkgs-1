From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [23.11] vesktop: update tsx dependency to ^4.6.1
Date: Wed, 13 Mar 2024 08:13:01 +0000
Message-ID: <295540.patch.56660ef690c0@nixpkgs.nixlore.dev>
In-Reply-To: <295540@nixpkgs.nixlore.dev>
References: <295540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295540/commits/56660ef690c04ef11304a3448af819cbefbd0157
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build failure caused by outdated versions of the tsx library
on Node 18.19+ (privatenumber/tsx#421).

Fixes #293083
---
 pkgs/by-name/ve/vesktop/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index afc58f1917f1..424b4efbcb26 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -3,6 +3,7 @@
 , stdenvNoCC
 , gcc13Stdenv
 , fetchFromGitHub
+, fetchpatch
 , substituteAll
 , makeWrapper
 , makeDesktopItem
@@ -75,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       dontBuild = true;
       dontFixup = true;
       outputHashMode = "recursive";
-      outputHash = "sha256-v6ibAcfYgr1VjGK7NUF4DKd5da03mZndPUAnSl++RqE=";
+      outputHash = "sha256-hW7GXaYzdUe23pf46HAtFpd742yL8Guwno0M3CIGpQQ=";
     };
 
   nativeBuildInputs = [
@@ -88,6 +89,11 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (substituteAll { inherit vencord; src = ./use_system_vencord.patch; })
     ./disable_update_checking.patch
+    (fetchpatch {
+      name = "use-tsx-4.6.1.patch";
+      url = "https://github.com/pluiedev/Vesktop/commit/5651f2674e90e21dc557733dcfcce9c9d316a10f.patch";
+      hash = "sha256-Qs87MuRrc8Sx3Gctfb90QJW3JyGqW6wI0aqtyzsP1aQ=";
+    })
   ];
 
   ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
