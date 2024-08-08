From: "duli" <duli4868@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: fix missing ccache libary path
Date: Thu, 08 Aug 2024 14:26:42 +0000
Message-ID: <333235.patch.9438548689f6@nixpkgs.nixlore.dev>
In-Reply-To: <333235@nixpkgs.nixlore.dev>
References: <333235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333235/commits/9438548689f6a5ece83607312b75e513683fe031
X-GitHub-Login: kilesduli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we only override stdenv with ccacheStdenv, we will miss libgcc.
However, both stdenv and ccacheStdenv can find libgcc in cc.cc.lib.

related issue: #303625
---
 pkgs/applications/editors/emacs/make-emacs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 868079e037f0..f995b073d377 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -136,8 +136,8 @@ let
   libGccJitLibraryPaths = [
     "${lib.getLib libgccjit}/lib/gcc"
     "${lib.getLib stdenv.cc.libc}/lib"
-  ] ++ lib.optionals (stdenv.cc?cc.libgcc) [
-    "${lib.getLib stdenv.cc.cc.libgcc}/lib"
+  ] ++ lib.optionals (stdenv.cc?cc.lib.libgcc) [
+    "${lib.getLib stdenv.cc.cc.lib.libgcc}/lib"
   ];
 
   inherit (if variant == "macport"
