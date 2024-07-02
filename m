From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 22:54:50 +0000
Message-ID: <324155.rc1663256848@nixpkgs.nixlore.dev>
In-Reply-To: <324155.rc1663237472@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.rc1663237472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663256848
X-GitHub-Login: paparodeo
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

i don't have aarch64 to test on. i suspect that making it unconditional means that MACHINE_ARCH doesn't need to get patched for aarch64 as well, and thus observing the comment saying that the header build needs to use 32 bit arch. it does change the layouts for the x64 darwin structures so i assume that the aarch64 ones have mismatched structure sizes as well.

i'd like this to be part of a followup given the lack of hardware and would require the PR to move staging. created https://github.com/NixOS/nixpkgs/pull/324440 -- will cause a merge conflict with this PR but should be easy enough to resolve.
