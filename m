From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 10 Jul 2024 09:19:20 +0000
Message-ID: <322573.rc1671928986@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1671899142@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1671899142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1671928986
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    # non-linux platforms may experience errors
> +    # on certain subcommands due to this issue.
> +    [
> +      llvmPackages.libcxx
> +      llvmPackages.libunwind
> +      musl
> +      xorg.libX11
> +    ];

Hmm I'm pretty sure that after after you'll move that comment nixfmt will format it. The best way to run it though is to use `direnv` (with a recent enough checkout that includes a `.envrc` file).
