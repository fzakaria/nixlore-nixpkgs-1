From: "lactose" <lactose@allthingslinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] emacs: remove unnecessary inputs for macport
Date: Wed, 26 Mar 2025 21:19:35 +0000
Message-ID: <393512.patch.cd9a65c08629@nixpkgs.nixlore.dev>
In-Reply-To: <393512@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512/commits/cd9a65c08629f14a04ea86db8d0ce2e3ae4d3e23
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages in pkgs.darwin.apple_sdk.frameworks are not needed when using
pkgs.darwin.apple-sdk (note the dash).
---
 pkgs/applications/editors/emacs/default.nix   | 15 --------
 .../applications/editors/emacs/make-emacs.nix | 36 -------------------
 2 files changed, 51 deletions(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 2f25212a9f55..75461dc60c78 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -6,21 +6,6 @@ lib.makeScope pkgs.newScope (
     inherit (self) callPackage;
     inheritedArgs = {
       inherit (pkgs.darwin) sigtool;
-      inherit (pkgs.darwin.apple_sdk.frameworks)
-        Accelerate
-        AppKit
-        Carbon
-        Cocoa
-        GSS
-        ImageCaptureCore
-        ImageIO
-        IOKit
-        OSAKit
-        Quartz
-        QuartzCore
-        WebKit
-        ;
-      inherit (pkgs.darwin.apple_sdk_11_0.frameworks) UniformTypeIdentifiers;
     };
   in
   {
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index ef8a5d923822..8c3773bca6ea 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -114,21 +114,6 @@
       "lucid"
   ),
 
-  # macOS dependencies for NS and macPort
-  Accelerate,
-  AppKit,
-  Carbon,
-  Cocoa,
-  GSS,
-  IOKit,
-  ImageCaptureCore,
-  ImageIO,
-  OSAKit,
-  Quartz,
-  QuartzCore,
-  UniformTypeIdentifiers,
-  WebKit,
-
   # test
   callPackage,
 }:
@@ -372,27 +357,6 @@ mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals withNS [
       librsvg
-      AppKit
-      GSS
-      ImageIO
-    ]
-    ++ lib.optionals (variant == "macport") [
-      Accelerate
-      AppKit
-      Carbon
-      Cocoa
-      IOKit
-      OSAKit
-      Quartz
-      QuartzCore
-      WebKit
-      # TODO are these optional?
-      GSS
-      ImageCaptureCore
-      ImageIO
-    ]
-    ++ lib.optionals (variant == "macport" && stdenv.hostPlatform.isAarch64) [
-      UniformTypeIdentifiers
     ];
 
   # Emacs needs to find movemail at run time, see info (emacs) Movemail
