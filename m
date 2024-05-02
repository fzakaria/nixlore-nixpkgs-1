From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucblogo: avoid use of a `wrapGAppsHook` alias
Date: Thu, 02 May 2024 20:43:30 +0000
Message-ID: <308612.patch.6df597d14e1d@nixpkgs.nixlore.dev>
In-Reply-To: <308612@nixpkgs.nixlore.dev>
References: <308612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308612/commits/6df597d14e1dddfea12ae3a7583b3f223b47aee0
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails with aliases disabled as:

    nix build --no-link -f. ucblogo --arg config '{allowAliases = false;}'
    error:
       … while calling the 'abort' builtin
         at lib/customisation.nix:269:13:
          268|        # which is especially relevant with allowAliases = false
          269|        else abort "lib.customisation.callPackageWith: ${error}";
             |             ^
          270|

       error: evaluation aborted with the following error message:
         'lib.customisation.callPackageWith: Function called without
           required argument "wrapGAppsHook" at pkgs/by-name/uc/ucblogo/package.nix:7,
           did you mean "wrapGAppsHook3" or "wrapGAppsHook4"?'
---
 pkgs/by-name/uc/ucblogo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/ucblogo/package.nix b/pkgs/by-name/uc/ucblogo/package.nix
index 40ccdecf6c68..08e3610b6fb2 100644
--- a/pkgs/by-name/uc/ucblogo/package.nix
+++ b/pkgs/by-name/uc/ucblogo/package.nix
@@ -4,7 +4,7 @@
 , wxGTK32
 , texinfo
 , tetex
-, wrapGAppsHook
+, wrapGAppsHook3
 , autoconf-archive
 , autoreconfHook
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoconf-archive
     texinfo
     tetex
-    wrapGAppsHook
+    wrapGAppsHook3
   ];
 
   buildInputs = [
