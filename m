From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nvc: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:20:51 +0000
Message-ID: <601005.patch.ad6c4911936f@nixpkgs.nixlore.dev>
In-Reply-To: <601005@nixpkgs.nixlore.dev>
References: <601005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601005/commits/ad6c4911936fac6621c9b6eb894e78620ed1cca0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvc/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nv/nvc/package.nix b/pkgs/by-name/nv/nvc/package.nix
index a2b3bf6b3630..257f1d7c3da4 100644
--- a/pkgs/by-name/nv/nvc/package.nix
+++ b/pkgs/by-name/nv/nvc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  bashNonInteractive,
   check,
   flex,
   pkg-config,
@@ -25,15 +26,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-J049HgwmBG9CqQNiP8sjf4/Yyvtngx2S4cqHBnveSVY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
-    check
     flex
     pkg-config
     which
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the scripts in libexec/nvc
     libffi
     llvm
     zlib
@@ -53,8 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--enable-vhpi"
     "--disable-lto"
+    "--with-llvm=${lib.getExe' (lib.getDev llvm) "llvm-config"}"
   ];
 
+  checkInputs = [ check ];
+
   doCheck = true;
 
   meta = {
