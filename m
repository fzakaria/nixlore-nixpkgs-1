From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-gpu-tools: 1.27.1 -> 1.29
Date: Wed, 04 Sep 2024 15:26:46 +0000
Message-ID: <339567.patch.dd31d1bd4b3b@nixpkgs.nixlore.dev>
In-Reply-To: <339567@nixpkgs.nixlore.dev>
References: <339567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339567/commits/dd31d1bd4b3bb90aebe3414b53b97685330031b8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/intel-gpu-tools/default.nix       | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/misc/intel-gpu-tools/default.nix b/pkgs/development/tools/misc/intel-gpu-tools/default.nix
index dcafe4ceeff4..63cb5f676539 100644
--- a/pkgs/development/tools/misc/intel-gpu-tools/default.nix
+++ b/pkgs/development/tools/misc/intel-gpu-tools/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitLab
-, fetchpatch
 
 # build time
 , bison
@@ -43,25 +42,16 @@
 
 stdenv.mkDerivation rec {
   pname = "intel-gpu-tools";
-  version = "1.27.1";
+  version = "1.29";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "drm";
     repo = "igt-gpu-tools";
     rev = "refs/tags/v${version}";
-    hash = "sha256-7Z9Y7uUjtjdQbB+xV/fvO18xB18VV7fBZqw1fI7U0jQ=";
+    hash = "sha256-t6DeFmIgTomMNwE53n5JicnvuCd/QfpNYWCdwPwc30E=";
   };
 
-  patches = [
-    # fixes pkgsMusl.intel-gpu-tools
-    # https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/138
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/void-linux/void-packages/111918317d06598fe1459dbe139923404f3f4b9d/srcpkgs/igt-gpu-tools/patches/musl.patch";
-      hash = "sha256-cvtwZg7js7O/Ww7puBTfVzLRji2bHTyV91+PvpH8qrg=";
-    })
-  ];
-
   nativeBuildInputs = [
     bison
     docbook_xsl
@@ -102,7 +92,7 @@ stdenv.mkDerivation rec {
   ];
 
   preConfigure = ''
-    patchShebangs tests man
+    patchShebangs lib man scripts tests
   '';
 
   hardeningDisable = [ "bindnow" ];
