From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] emacs: remove jansson
Date: Fri, 14 Mar 2025 00:19:59 +0000
Message-ID: <389689.patch.866de42bb91c@nixpkgs.nixlore.dev>
In-Reply-To: <389689@nixpkgs.nixlore.dev>
References: <389689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389689/commits/866de42bb91c75ca25ef2594f0c91761e944792e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because Emacs >= 30 has native JSON support and we no longer provide support for
older Emacsen.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index f49c68c939b0..fb72d591f51f 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -29,7 +29,6 @@
   gtk3-x11,
   harfbuzz,
   imagemagick,
-  jansson,
   libXaw,
   libXcursor,
   libXft,
@@ -83,8 +82,6 @@
   withGlibNetworking ? withPgtk || withGTK3 || (withX && withXwidgets),
   withGpm ? stdenv.hostPlatform.isLinux,
   withImageMagick ? lib.versionOlder version "27" && (withX || withNS),
-  # Emacs 30+ has native JSON support
-  withJansson ? lib.versionOlder version "30",
   withMailutils ? true,
   withMotif ? false,
   withNS ? stdenv.hostPlatform.isDarwin && !(variant == "macport" || noGui),
@@ -283,9 +280,6 @@ mkDerivation (finalAttrs: {
       gnutls
       (lib.getDev harfbuzz)
     ]
-    ++ lib.optionals withJansson [
-      jansson
-    ]
     ++ [
       libxml2
       ncurses
