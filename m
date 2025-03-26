From: "lactose" <lactose@allthingslinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] emacs-macport: upgrade apple-sdk to apple-sdk_14
Date: Wed, 26 Mar 2025 21:19:36 +0000
Message-ID: <393512.patch.c1db941fdba4@nixpkgs.nixlore.dev>
In-Reply-To: <393512@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512/commits/c1db941fdba44e374d4b982d8cf1cfc5caea444c
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The macport has optional features up to macOS 14, but apple-sdk defaults to 11.3, so none of them will compile.
Upgrading the SDK will not impact functionality on older versions of macOS as there are also runtime checks.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 8c3773bca6ea..49468aeb80ec 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -13,7 +13,7 @@
   Xaw3d,
   acl,
   alsa-lib,
-  apple-sdk,
+  apple-sdk_14,
   autoreconfHook,
   cairo,
   dbus,
@@ -190,7 +190,7 @@ mkDerivation (finalAttrs: {
                 ]
                 ++ lib.optionals stdenv.hostPlatform.isDarwin [
                   # The linker needs to know where to find libSystem on Darwin.
-                  "${apple-sdk.sdkroot}/usr/lib"
+                  "${apple-sdk_14.sdkroot}/usr/lib"
                 ]
               )
             )
