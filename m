From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.6.3 -> 0.7.0
Date: Fri, 29 Nov 2024 18:27:50 +0000
Message-ID: <360174.rc1863842764@nixpkgs.nixlore.dev>
In-Reply-To: <360174.rc1863836650@nixpkgs.nixlore.dev>
References: <360174@nixpkgs.nixlore.dev> <360174.rc1863836650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360174#discussion_r1863842764
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -59,8 +59,14 @@ buildDotnetModule (finalAttrs: {
> [...]
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  # TODO: remove SDK 8; StrawberryShake currently needs it
> +  dotnet-sdk =
> +    with dotnetCorePackages;
> +    combinePackages [
> +      sdk_8_0

Trying with a combined runtime instead of SDK seems to expose a bug somewhere:
```sh
$ nix-build -A nexusmods-app

 error: attribute 'unwrapped' missing
 at /home/matt/nixpkgs/nexus/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix:56:58:
     55|         # this is used for DOTNET_ROOT, so we need unwrapped
     56|         dotnetRuntime = if (dotnet-runtime != null) then dotnet-runtime.unwrapped else null;
       |                                                          ^
     57|         wrapperPath = lib.makeBinPath [ which coreutils ];
```
Patch
```diff
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 87e7d475bb07..6d05fdf89b1d 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -60,13 +60,11 @@ buildDotnetModule (finalAttrs: {
   mapNuGetDependencies = true;
 
   # TODO: remove SDK 8; StrawberryShake currently needs it
-  dotnet-sdk =
-    with dotnetCorePackages;
-    combinePackages [
-      sdk_9_0
-      sdk_8_0
-    ];
-  dotnet-runtime = dotnetCorePackages.runtime_9_0;
+  dotnet-sdk = dotnetCorePackages.sdk_9_0;
+  dotnet-runtime = with dotnetCorePackages; combinePackages [
+    runtime_9_0
+    runtime_8_0
+  ];
 
   postPatch = ''
     # for some reason these tests fail (intermittently?) with a zero timestamp
```
Full trace
```sh
$ nix-build -A nexusmods-app --show-trace
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nexusmods-app-0.7.0'
         whose name attribute is located at /home/matt/nixpkgs/nexus/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'nexusmods-app-0.7.0'
         at /home/matt/nixpkgs/nexus/pkgs/stdenv/generic/make-derivation.nix:380:7:
          379|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          380|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          381|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'dotnet-fixup-hook'
         whose name attribute is located at /home/matt/nixpkgs/nexus/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'dotnetRuntime' of derivation 'dotnet-fixup-hook'
         at /home/matt/nixpkgs/nexus/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix:56:9:
           55|         # this is used for DOTNET_ROOT, so we need unwrapped
           56|         dotnetRuntime = if (dotnet-runtime != null) then dotnet-runtime.unwrapped else null;
             |         ^
           57|         wrapperPath = lib.makeBinPath [ which coreutils ];

       error: attribute 'unwrapped' missing
       at /home/matt/nixpkgs/nexus/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix:56:58:
           55|         # this is used for DOTNET_ROOT, so we need unwrapped
           56|         dotnetRuntime = if (dotnet-runtime != null) then dotnet-runtime.unwrapped else null;
             |                                                          ^
           57|         wrapperPath = lib.makeBinPath [ which coreutils ];
```
