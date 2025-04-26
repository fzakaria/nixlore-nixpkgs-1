From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: migrate to the new meson build system
Date: Sat, 26 Apr 2025 15:38:21 +0000
Message-ID: <399190.rc2061405930@nixpkgs.nixlore.dev>
In-Reply-To: <399190.rc2048546750@nixpkgs.nixlore.dev>
References: <399190@nixpkgs.nixlore.dev> <399190.rc2048546750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399190#discussion_r2061405930
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -128,18 +144,16 @@ buildPythonApplication rec {
> [...]
> +  buildPhase = ''
> +    ninja -C build
> +  '';
>  
> -    runHook postCheck
> +  installPhase = ''
> +    ninja -C build install
>    '';

It's because `meson` here comes from `python3Packages`, and that doesn't have the setup hook.

```diff
diff --git i/pkgs/applications/misc/lutris/default.nix w/pkgs/applications/misc/lutris/default.nix
index ed47f1da38d5..ff5dcb3cc044 100644
--- i/pkgs/applications/misc/lutris/default.nix
+++ w/pkgs/applications/misc/lutris/default.nix
@@ -144,18 +144,6 @@ buildPythonApplication rec {
       --replace '"libmagic.so.1"' "'${lib.getLib file}/lib/libmagic.so.1'"
   '';
 
-  configurePhase = ''
-    meson setup build --prefix=$out
-  '';
-
-  buildPhase = ''
-    ninja -C build
-  '';
-
-  installPhase = ''
-    ninja -C build install
-  '';
-
   # avoid double wrapping
   dontWrapGApps = true;
   makeWrapperArgs = [
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index b03ffcc2e61f..8405637408b0 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -15225,7 +15225,9 @@ with pkgs;
     lua = lua5_1;
   };
 
-  lutris-unwrapped = python3.pkgs.callPackage ../applications/misc/lutris { };
+  lutris-unwrapped = python3.pkgs.callPackage ../applications/misc/lutris {
+    inherit (pkgs) meson;
+  };
   lutris = callPackage ../applications/misc/lutris/fhsenv.nix { };
   lutris-free = lutris.override {
     steamSupport = false;
```
