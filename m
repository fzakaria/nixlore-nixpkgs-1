From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: init at 0.16.0
Date: Fri, 02 Aug 2024 11:11:27 +0000
Message-ID: <267239.rc1701707772@nixpkgs.nixlore.dev>
In-Reply-To: <267239.rc1700510693@nixpkgs.nixlore.dev>
References: <267239@nixpkgs.nixlore.dev> <267239.rc1700510693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267239#discussion_r1701707772
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    patchelf --add-rpath '${lib.makeLibraryPath [
> +      xorg.libX11
> +      xorg.libXi
> +      xorg.libXcursor
> +      xorg.libXrandr
> +      vulkan-loader
> +    ]}' "$out/bin/veloren-voxygen"
> +  '';

It doesn't seem to work well:
```
       > auto-patchelf: 4 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/175afjmxpg943gil13s23h0mksrzfsgr-veloren-0.15.0/bin/veloren-server-cli
       > error: auto-patchelf could not satisfy dependency libshaderc_shared.so.1 wanted by /nix/store/175afjmxpg943gil13s23h0mksrzfsgr-veloren-0.15.0/bin/veloren-voxygen
       > error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/175afjmxpg943gil13s23h0mksrzfsgr-veloren-0.15.0/bin/veloren-voxygen
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/175afjmxpg943gil13s23h0mksrzfsgr-veloren-0.15.0/bin/veloren-voxygen
```
I did 
```patch
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -67,7 +68,11 @@ rustPlatform.buildRustPackage {
     substituteInPlace common/assets/src/lib.rs --subst-var-by assets '${assets}'
   '';
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchelfHook
+  ];
+
   buildInputs = [
     alsa-lib
     udev
@@ -75,6 +80,15 @@ rustPlatform.buildRustPackage {
     libxkbcommon
   ];
 
+  # Required but not explicitly requested libraries
+  runtimeDependencies = [
+    xorg.libX11
+    xorg.libXi
+    xorg.libXcursor
+    xorg.libXrandr
+    vulkan-loader
+  ];
+
   buildNoDefaultFeatures = true;
   buildFeatures = [ "default-publish" ];
 
@@ -97,17 +111,6 @@ rustPlatform.buildRustPackage {
   # Some tests require internet access
   doCheck = false;
 
-  postFixup = ''
-    # Add required but not explicitly requested libraries
-    patchelf --add-rpath '${lib.makeLibraryPath [
-      xorg.libX11
-      xorg.libXi
-      xorg.libXcursor
-      xorg.libXrandr
-      vulkan-loader
-    ]}' "$out/bin/veloren-voxygen"
-  '';
-
   postInstall = ''
     install -Dm644 assets/voxygen/net.veloren.veloren.desktop -t "$out/share/applications"
     install -Dm644 assets/voxygen/net.veloren.veloren.png "$out/share/pixmaps"
```
