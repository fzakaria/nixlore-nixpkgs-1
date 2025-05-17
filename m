From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.buildPackages.rustc: reuse build platform compiler
Date: Sat, 17 May 2025 16:47:03 +0000
Message-ID: <407790.rc2094164844@nixpkgs.nixlore.dev>
In-Reply-To: <407790.rc2094080045@nixpkgs.nixlore.dev>
References: <407790@nixpkgs.nixlore.dev> <407790.rc2094080045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407790#discussion_r2094164844
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -97,24 +98,60 @@ in
> [...]
> +          #
> +          # The longer‐term fix would be to get Rust to use a more
> +          # nuanced understanding of platforms, such as by explicitly
> +          # constructing and passing Rust JSON target definitions that
> +          # let us distinguish the platforms in cases like these. That
> +          # would also let us supplant various hacks around the
> +          # wrappers and hooks that we currently need.
> +          if fastCross && lib.systems.equals stdenv.targetPlatform pkgsStatic.stdenv.targetPlatform then

> the build fails due to missing static versions of build platform dependencies. 

Looking at it from a different angle, any way to provide these static versions in the "right" place, instead of this workaround?

(you probably considered this already...)
