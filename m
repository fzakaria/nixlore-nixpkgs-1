From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0-unstable-2024-09-09 -> 0-unstable-2025-01-14
Date: Wed, 15 Jan 2025 10:59:09 +0000
Message-ID: <373903.rc1916357367@nixpkgs.nixlore.dev>
In-Reply-To: <373903.patch.57e6060a4467@nixpkgs.nixlore.dev>
References: <373903@nixpkgs.nixlore.dev> <373903.patch.57e6060a4467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373903#discussion_r1916357367
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix

It builds for me on x86_64-linux, maybe cache issues

I also applied these changes

```diff
diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index b90a3ec9cc7f..eddb0ebaeafd 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -41,22 +41,24 @@
 let
   customPython = python3.withPackages (
     ps: with ps; [
-      #dbus-python
-      #packaging
-      #pip
-      #six
-      #virtualenv
+      dbus-python
+      packaging
+      pip
+      six
+      virtualenv
+    ]
+  );
+  runtimePaths = lib.makeLibraryPath (
+    lib.optionals (stdenv.hostPlatform.isLinux) [
+      xorg.libXcursor
+      xorg.libXrandr
+      xorg.libXi
+      libxkbcommon
+      vulkan-loader
+      wayland
+      libGL
     ]
   );
-  runtimePaths = lib.makeLibraryPath (lib.optionals (stdenv.hostPlatform.isLinux) [
-    xorg.libXcursor
-    xorg.libXrandr
-    xorg.libXi
-    libxkbcommon
-    vulkan-loader
-    wayland
-    libGL
-  ]);
 in
 
 rustPlatform.buildRustPackage {
@@ -67,7 +69,7 @@ rustPlatform.buildRustPackage {
     owner = "servo";
     repo = "servo";
     rev = "f5ef8aaed32e6a6da3faca3a710e73cd35c31059";
-    hash = "sha256-SX1OdMAQ42YE0n5LSiLsM1C1Jmr/TwgGMlui+Qhi3W4=";
+    hash = "sha256-LaAg07Lp/oWNsrtqM6UrqmPAm/ajmPJPZb5O7q9eLO8=";
   };
 
   # need to use a `Cargo.lock` as there are git dependencies
```
