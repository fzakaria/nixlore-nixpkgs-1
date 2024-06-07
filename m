From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 01:33:50 +0000
Message-ID: <317861.rc1630507191@nixpkgs.nixlore.dev>
In-Reply-To: <317861.rc1630502787@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev> <317861.rc1630502787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#discussion_r1630507191
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.13/default.nix b/pkgs/development/compilers/zig/0.13/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  env.ZIG_GLOBAL_CACHE_DIR = "$TMPDIR/zig-cache";
> +
> +  doInstallCheck = true;
> +
> +  # strictDeps breaks zig when clang is being used.
> +  # https://github.com/NixOS/nixpkgs/issues/317055#issuecomment-2148438395
> +  strictDeps = !stdenv.cc.isClang;

True though I don't think of `strictDeps` being `false` is a downgrade when it causes a breakage in certain scenarios. We should look into fixing this properly but a different PR can do that.
