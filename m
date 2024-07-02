From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 22:41:37 +0000
Message-ID: <324155.rc1663244263@nixpkgs.nixlore.dev>
In-Reply-To: <324155.rc1663237472@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.rc1663237472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663244263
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

I’d also add this can be done unconditionally. I do something similar in https://github.com/NixOS/nixpkgs/pull/256590/commits/37a87d0d1a5e9dbd1499e744bf68283da48eddb7, but I think this way is probably cleaner. I can’t remember why I didn’t specify a full path to for `MIGCC` in that commit.
