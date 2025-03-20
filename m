From: "Jonathan Carroll Otsuka" <pitas.axioms0c@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 00:04:15 +0000
Message-ID: <391407.patch.6a9b3389607f@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407/commits/6a9b3389607f244ce3ff5ad1152446cd6dc81a7a
X-GitHub-Login: djgoku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the issue around macOS and `too many open files`.

Prior work:

https://github.com/d12frosted/homebrew-emacs-plus/commit/4b34ed7402a4f3e1f212b2c6fa0851f4b59e247c

Context:

https://en.liujiacai.net/2022/09/03/emacs-maxopenfiles/
---
 pkgs/applications/editors/emacs/make-emacs.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index ef8a5d923822..e203a5fd3506 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -460,10 +460,13 @@ mkDerivation (finalAttrs: {
       NATIVE_FULL_AOT = "1";
       LIBRARY_PATH = lib.concatStringsSep ":" libGccJitLibraryPaths;
     }
-    // lib.optionalAttrs (variant == "macport") {
-      # Fixes intermittent segfaults when compiled with LLVM >= 7.0.
-      # See https://github.com/NixOS/nixpkgs/issues/127902
-      NIX_CFLAGS_COMPILE = "-include ${./macport_noescape_noop.h}";
+    // {
+      NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
+        # Fixes intermittent segfaults when compiled with LLVM >= 7.0.
+        # See https://github.com/NixOS/nixpkgs/issues/127902
+        (lib.optionalString (variant == "macport") "-include ${./macport_noescape_noop.h}")
+        (lib.optionalString stdenv.hostPlatform.isDarwin "-DFD_SETSIZE=10000 -DDARWIN_UNLIMITED_SELECT")
+      ];
     };
 
   enableParallelBuilding = true;
