From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 22:36:08 +0000
Message-ID: <324155.rc1663237472@nixpkgs.nixlore.dev>
In-Reply-To: <324155.patch.3cb23cec239d@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.patch.3cb23cec239d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663237472
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
> @@ -72,15 +72,19 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
>    HOST_FLEX = "flex";
>    HOST_BISON = "bison";
>    HOST_GM4 = "m4";
> -  MIGCC = "cc";
> +  # use unwrapped clang to generate headers because wrapper is not compatible with a 32 bit -arch.
> +  # aarch64 should likely do this as well and remove the --replace MACHINE_ARCH above
> +  MIGCC = if stdenv.isx86_64 && lib.versionAtLeast stdenv.hostPlatform.darwinSdkVersion "11"
> +    then "${lib.getBin buildPackages.stdenv.cc.cc}/bin/clang"

`mig` needs to target the build platform because it’s run at build time to generate headers.

```suggestion
    then "${lib.getBin pkgsBuildBuild.stdenv.cc.cc}/bin/clang"
```
