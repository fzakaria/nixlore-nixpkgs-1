From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Thu, 23 May 2024 06:49:51 +0000
Message-ID: <313539.rc1611097488@nixpkgs.nixlore.dev>
In-Reply-To: <313539.rc1610138972@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev> <313539.rc1610138972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#discussion_r1611097488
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

We should remove it from this PR.  There should be no predicates for CPU type.

(Another reason I thought of overnight: Apple Silicon doesn't even necessarily imply 16K pages! You can run a 4K kernel, although lots of stuff currently won't work, it's not some fundamental limitation of the CPU.)
