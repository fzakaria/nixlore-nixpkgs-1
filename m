From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Thu, 23 May 2024 07:48:05 +0000
Message-ID: <313539.rc1611178002@nixpkgs.nixlore.dev>
In-Reply-To: <313539.rc1610138972@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev> <313539.rc1610138972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#discussion_r1611178002
X-GitHub-Login: alyssais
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

Ah, when I say that "there should be no predicates for CPU type", I meant that they shouldn't exist, not just that they shouldn't be used in the Zig package.  As I said, I would be surprised if having conditionals based on target CPU (as opposed to passing it to a compiler, etc.) is ever the right thing to do.
