From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-sdk: Include man pages starting from version 15
Date: Sun, 18 May 2025 21:03:25 +0000
Message-ID: <408480.rc2094625987@nixpkgs.nixlore.dev>
In-Reply-To: <408480.rc2094616492@nixpkgs.nixlore.dev>
References: <408480@nixpkgs.nixlore.dev> <408480.rc2094616492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408480#discussion_r2094625987
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix b/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  stdenv,
> +}:
> +
> +self: super: let
> +  # Tricky: fetchSDK cannot be called with boot fetchurl
> +  isBoot = stdenv.name != "bootstrap-stage0-stdenv-darwin";

Sorry, missed this and just got home. This is surprising to me as well, and `--show-trace` is a whole mess. There are a few interesting lines which show it trying to evaluate the Linux stdenv (which somehow triggered apple-sdk):

```
       … while evaluating 'pkgs' to select 'formats.ini' on it
         at /Users/zhaofeng/Git/nixpkgs-2/nixos/modules/services/hardware/bluetooth.nix:26:12:
[...]
       … while evaluating 'prevStage' to select 'binutils-unwrapped' on it
         at /Users/zhaofeng/Git/nixpkgs-2/pkgs/stdenv/linux/default.nix:736:37:
```

Minimal diff to trigger this:

```diff
diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 04b32f07a642..1de364bb71ad 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -28,6 +28,7 @@ let
   sdkVersion = sdkInfo.version;
 
   fetchSDK = callPackage ./common/fetch-sdk.nix { };
+  src = fetchSDK sdkInfo;
 
   phases = lib.composeManyExtensions (
     [
@@ -39,7 +40,7 @@ let
       (callPackage ./common/process-stubs.nix { })
     ]
     # Avoid infinite recursions by not propagating certain packages, so they can themselves build with the SDK.
-    ++ lib.optionals (!enableBootstrap) [
+    ++ lib.optionals ((src ? whatever && false) || !enableBootstrap) [
       (callPackage ./common/propagate-inputs.nix { })
       (callPackage ./common/propagate-xcrun.nix { })
     ]
```

Run:

```
nix-instantiate --eval --strict --json --show-trace ./pkgs/top-level/release-attrpaths-superset.nix -A paths
```
