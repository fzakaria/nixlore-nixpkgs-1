From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/72] coreutils: remove spurious option
Date: Sun, 17 Mar 2024 07:48:12 +0000
Message-ID: <296581.patch.246fde68ebb1@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/246fde68ebb10777be30a72a957b5fd00527453c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreutils/default.nix | 5 ++---
 pkgs/top-level/all-packages.nix       | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 35c5a1ca74d5..3d1f8c05a044 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -17,7 +17,6 @@
 , withOpenssl ? !minimal, openssl
 , withPrefix ? false
 , singleBinary ? if stdenv.isFreeBSD then false else "symlinks" # you can also pass "shebangs" or false
-, withAutoreconf ? true,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus cannot use
@@ -86,8 +85,8 @@ stdenv.mkDerivation rec {
   separateDebugInfo = true;
 
   # autoreconfHook is due to patch, normally only needed for cygwin
-  nativeBuildInputs = optionals withAutoreconf [ autoreconfHook ]
-  ++ [
+  nativeBuildInputs = [
+    autoreconfHook
     perl
     xz.bin
   ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a85676b9bb6c..d1757084fa3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1180,7 +1180,7 @@ with pkgs;
               gmpSupport = false;
               aclSupport = false;
               attrSupport = false;
-              withAutoreconf = false;
+              autoreconfHook = null;
             };
             inherit perl;
           };
