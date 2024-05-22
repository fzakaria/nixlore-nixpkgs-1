From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Wed, 22 May 2024 16:21:06 +0000
Message-ID: <313539.rc1610289089@nixpkgs.nixlore.dev>
In-Reply-To: <313539.rc1610138972@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev> <313539.rc1610138972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#discussion_r1610289089
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -64,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> +    # Zig does not support Apple Silicon on Linux yet.
> +    # Ref: https://github.com/ziglang/zig/issues/16331
> +    broken = stdenv.isLinux && targetPlatform.isAppleSilicon;

Yeah though this feels like it kinda gets off topic on this particular PR. Could raise an issue with the maintainers and get their thoughts.
