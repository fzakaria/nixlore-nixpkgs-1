From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sooperlooper: 1.7.8 -> 1.7.9, unbreak
Date: Tue, 15 Apr 2025 00:22:52 +0000
Message-ID: <398722.patch.e727b2e847aa@nixpkgs.nixlore.dev>
In-Reply-To: <398722@nixpkgs.nixlore.dev>
References: <398722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398722/commits/e727b2e847aa5db0fb2864e902faf863342d3711
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sooperlooper/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/so/sooperlooper/package.nix b/pkgs/by-name/so/sooperlooper/package.nix
index 2dd184be7ecf..441793caec61 100644
--- a/pkgs/by-name/so/sooperlooper/package.nix
+++ b/pkgs/by-name/so/sooperlooper/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
   which,
@@ -23,23 +22,15 @@
 
 stdenv.mkDerivation rec {
   pname = "sooperlooper";
-  version = "1.7.8";
+  version = "1.7.9";
 
   src = fetchFromGitHub {
     owner = "essej";
     repo = "sooperlooper";
     rev = "v${version}";
-    sha256 = "sha256-Lrsz/UDCgoac63FJ3CaPVaYwvBtzkGQQRLhUi6lUusE=";
+    sha256 = "sha256-bPu/VWTJLSIMoJSEQb+/nqtTpkPtCNVuXA17XsnFSP0=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "10-build_with_wx_32.patch";
-      url = "https://sources.debian.org/data/main/s/sooperlooper/1.7.8~dfsg0-2/debian/patches/10-build_with_wx_32.patch";
-      sha256 = "sha256-NF/w+zgRBNkSTqUJhfH9kQogXSYEF70pCN+loR0hjpg=";
-    })
-  ];
-
   autoreconfPhase = ''
     patchShebangs ./autogen.sh
     ./autogen.sh
@@ -67,6 +58,9 @@ stdenv.mkDerivation rec {
     fftw
   ];
 
+  # see https://bugs.gentoo.org/925275
+  CPPFLAGS = "-fpermissive";
+
   enableParallelBuilding = true;
 
   meta = with lib; {
