From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] emacs: fix native compilaton on Darwin
Date: Tue, 31 Dec 2024 14:37:40 +0000
Message-ID: <369690.patch.b876879463ae@nixpkgs.nixlore.dev>
In-Reply-To: <369690@nixpkgs.nixlore.dev>
References: <369690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369690/commits/b876879463ae7f0cf386161011213f40b9368a4d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b904748936817440244a757aadb91a06200b2320)
---
 pkgs/applications/editors/emacs/make-emacs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 7bae78f35e70..012b9ed50440 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -11,6 +11,7 @@
 , Xaw3d
 , acl
 , alsa-lib
+, apple-sdk
 , autoreconfHook
 , cairo
 , dbus
@@ -163,6 +164,9 @@ mkDerivation (finalAttrs: {
           "${lib.getBin stdenv.cc.cc}/bin"
           "${lib.getBin stdenv.cc.bintools}/bin"
           "${lib.getBin stdenv.cc.bintools.bintools}/bin"
+        ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          # The linker needs to know where to find libSystem on Darwin.
+          "${apple-sdk.sdkroot}/usr/lib"
         ])));
     })
   ];
