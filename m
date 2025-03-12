From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Wed, 12 Mar 2025 12:14:19 +0000
Message-ID: <389036.rc1991362861@nixpkgs.nixlore.dev>
In-Reply-To: <389036.rc1990898813@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev> <389036.rc1990898813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#discussion_r1991362861
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -176,12 +179,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -            "gcc"
> -            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc"
> +            "$CC"
> +            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}$CC"
>            ];
>            "c++" = [
> -            "g++"
> -            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++"

> Yes, this is what i mean "$CC" is equivalent to ${"gcc" if stdenv.hostPlatform.isLinux else "clang"}

I see now. It'd be great to bring back this version of the changes proposed, and put a Nix comment explaining this.
