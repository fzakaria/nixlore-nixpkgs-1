From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image2display: init at 1.1.6.0
Date: Sun, 16 Feb 2025 16:07:23 +0000
Message-ID: <382537.c2661501030@nixpkgs.nixlore.dev>
In-Reply-To: <382537@nixpkgs.nixlore.dev>
References: <382537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382537#issuecomment-2661501030
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some suggestions:
```diff
diff --git a/pkgs/by-name/im/image2display/package.nix b/pkgs/by-name/im/image2display/package.nix
index b3730f2f49cc..31bbe1a5f338 100644
--- a/pkgs/by-name/im/image2display/package.nix
+++ b/pkgs/by-name/im/image2display/package.nix
@@ -1,8 +1,9 @@
 {
-  pkgs,
   lib,
   buildDotnetModule,
   fetchFromGitHub,
+  dotnet-sdk_9,
+  nix-update-script,
 }:
 
 let
@@ -21,16 +22,17 @@ buildDotnetModule {
 
   nugetDeps = ./deps.json;
 
-  dotnet-sdk = pkgs.dotnet-sdk_9;
+  dotnet-sdk = dotnet-sdk_9;
 
   projectFile = "Image2Display/Image2Display/Image2Display.csproj";
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script {};
+
+  meta = {
+    description = "Cross-platform image and font data processing tool for generating data usable by microcontrollers";
     homepage = "https://github.com/chenxuuu/image2display/blob/master/README_EN.md";
-    description = "A cross-platform image and font data processing tool for generating data usable by microcontrollers.";
-    license = licenses.mit;
-    platforms = platforms.all;
-    mainProgram = "Image2Display";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bubblepipe ];
+    mainProgram = "Image2Display";
   };
 }
```

Please make a separate commit for adding yourself to the mainainers list.

Also I think `libHarfBuzzSharp.so` and `libSkiaSharp.so` should not be in `bin/`.
