From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] uim: 1.8.8 -> 1.8.9
Date: Sat, 04 Jan 2025 19:25:56 +0000
Message-ID: <370949.patch.75f5ce8906b8@nixpkgs.nixlore.dev>
In-Reply-To: <370949@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949/commits/75f5ce8906b8711379574cd84c8ef669d4d4269a
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/uim/default.nix | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
index c7d73bd0e266..94fac0cb443f 100644
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -3,7 +3,6 @@ args@{
   stdenv,
   gcc13Stdenv,
   fetchFromGitHub,
-  fetchpatch,
   shared-mime-info,
   autoconf,
   automake,
@@ -59,15 +58,15 @@ let
 in
 
 stdenv.mkDerivation rec {
-  version = "1.8.8";
+  version = "1.8.9";
   pname = "uim";
 
   src = fetchFromGitHub {
     owner = "uim";
     repo = "uim";
-    rev = "2c0958c9c505a87e70e344c2192e2e5123c71ea5";
+    rev = version;
     fetchSubmodules = true;
-    sha256 = "1hkjxi5r49gcna37m3jvykny5hz9ram4y8a3q7lw4qzr52mz9pdp";
+    hash = "sha256-OqbtuoV9xPg51BhboP4EtTZA2psd8sUk3l3RfvYtv3w=";
   };
 
   nativeBuildInputs =
@@ -125,18 +124,6 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./data-hook.patch
-
-    # Pull upstream fix for -fno-common toolchains
-    #   https://github.com/uim/libgcroots/pull/4
-    (fetchpatch {
-      name = "libgcroots-fno-common.patch";
-      url = "https://github.com/uim/libgcroots/commit/7e39241344ad0663409e836560ae6b5eb231e1fc.patch";
-      sha256 = "0iifcl5lk8bvl0cflm47gkymg88aiwzj0gxh2aj3mqlyhvyx78nz";
-      # Patch comes from git submodule. Relocate as:
-      # a/include/private/gc_priv.h -> a/sigscheme/libgcroots/include/private/gc_priv.h
-      stripLen = 1;
-      extraPrefix = "sigscheme/libgcroots/";
-    })
   ];
 
   configureFlags =
