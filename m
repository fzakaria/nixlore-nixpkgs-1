From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Wed, 09 Jul 2025 23:29:31 +0000
Message-ID: <420035.c3054428387@nixpkgs.nixlore.dev>
In-Reply-To: <420035@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#issuecomment-3054428387
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Review 1
Getting this error on my aarch64-linux mba machine on startup. This program might not be supported for aarch64 systems (only "x86_64-linux"). Darwin support should probably also be looked into, but not a blocker.

```shellsession
/nix/store/ggqxa5if69pz59j7jffzn7s8d00faijf-pixieditor-2.0.0.99-dev/lib/pixieditor/PixiEditor.Desktop: symbol lookup error: /nix/store/ggqxa5if69pz59j7jffzn7s8d00faijf-pixieditor-2.0.0.99-dev/lib/pixieditor/libSkiaSharp.so: undefined symbol: FT_Get_BDF_Property
```

-----

Regarding `desktopItems` and `postInstall`, I think it would be a better approach for upstream to better support XDG. They should track their own desktop file and icons. This would drop much of the unneeded complexity of this derivation (like `librsvg` in `nativeBuildInputs`)

I'd suggest contacting upstream and suggesting this change, an upstream PR would be very helpful.

-----
A revision for `meta.description/longDescription` "Universal" feels too vague.
``` diff
diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index f087327962fe..9cea5db19fc2 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -149,10 +149,17 @@ buildDotnetModule (finalAttrs: {
   '';

   meta = {
-    description = "Universal editor for all your 2D needs";
+    description = "Versatile 2D image editor and platform";
     longDescription = ''
-      PixiEditor is a universal 2D platform that aims to provide you with tools and features for all your 2D needs.
-      Create beautiful sprites for your games, animations, edit images, create logos. All packed in an eye-friendly dark theme
+    PixiEditor is a universal 2D platform that aims to provide you
+    with tools and features for all your 2D needs. Create beautiful
+    sprites for your games, animations, edit images, create logos. All
+    packed in an eye-friendly dark theme designed to be familiar.
+
+    It comes with multiple toolsets:
+    - Pixel art - it contains tool suited for pixel-perfect scenarios
+    - Painting - Basic painting tools, soft brushes, anti aliased shapes
+    - Vector - Shapes and paths for creating vectors
     '';
     homepage = "https://pixieditor.com";
     changelog = "https://forum.pixieditor.net/t/changelog-${

```
-----
And for the argument list at the top, you don't have to space out the arguments, listing them by order of use/reference is fine.
