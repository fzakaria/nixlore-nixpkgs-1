From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny: fix build on x86_64-darwin
Date: Mon, 13 May 2024 07:55:07 +0000
Message-ID: <311138.rc1598031662@nixpkgs.nixlore.dev>
In-Reply-To: <311138.patch.6dfc689e95f2@nixpkgs.nixlore.dev>
References: <311138@nixpkgs.nixlore.dev> <311138.patch.6dfc689e95f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311138#discussion_r1598031662
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny/default.nix b/pkgs/applications/networking/instant-messengers/cinny/default.nix
> @@ -29,6 +29,9 @@ buildNpmPackage rec {
>  
>    npmDepsHash = "sha256-4R+To2LhcnEM9x1noo6MhCckyBKgPWiAi7zgDqAmaN0=";
>  
> +  # Fix error: no member named 'aligned_alloc' in the global namespace
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";

so this is due to darwin x64 defaulting to the 10.12 sdk and aligned_alloc only available in later versions, 10.15 maybe? aarch64-darwin uses the 11 sdk, which is why this fails on x64 and not aarch64.

using `overrideSDK` one can change the sdk version used though it seems somewhat tricky to get correct, at least that's been my experience.

anyway, i got the build to work using the diff bellow. though, i'm not clear if that is correct usage as overrideSDK can take a set, eg: ` { darwinMinVersion = "10.15";  darwinSdkVersion = "11.0"; }` to also set the minVersion, where just using a string only sets the SdkVersion.

overridesdk.diff
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f4e2cba31d5..7adc66d8028f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4566,7 +4566,14 @@ with pkgs;
 
   cht-sh = callPackage ../tools/misc/cht.sh { };
 
-  cinny = callPackage ../applications/networking/instant-messengers/cinny { };
+  cinny = let
+    stdenv' = if stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "11"
+        then overrideSDK stdenv "11.0"
+        else stdenv;
+  in
+  callPackage ../applications/networking/instant-messengers/cinny {
+    buildNpmPackage = buildNpmPackage.override { stdenv = stdenv'; };
+  };
 
   cinny-desktop = callPackage ../applications/networking/instant-messengers/cinny-desktop { };
 
```
