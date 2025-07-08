From: "Ian Kerins" <git@isk.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "emacs: disable native compilation on Darwin"
Date: Tue, 08 Jul 2025 05:41:14 +0000
Message-ID: <423403.patch.baa87a0cea5b@nixpkgs.nixlore.dev>
In-Reply-To: <423403@nixpkgs.nixlore.dev>
References: <423403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423403/commits/baa87a0cea5b015f801072a77afb714523a31fd2
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9fc2bfda831466bbc62182f2095f5773eb51342d.

As described in
https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-3043599654,
native compilation once again works on macOS after libarchive was
updated to 3.8.0.

I have set this flag on an m3 macbook (ARM) and emacs seems to work just
fine.

Closes #395169.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index abb61a2a228c..ac981809ca16 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -67,11 +67,7 @@
   zlib,
 
   # Boolean flags
-
-  # FIXME: Native compilation breaks build and runtime on macOS 15.4;
-  # see <https://github.com/NixOS/nixpkgs/issues/395169>.
-  withNativeCompilation ?
-    stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin,
+  withNativeCompilation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   noGui ? false,
   srcRepo ? true,
   withAcl ? false,
