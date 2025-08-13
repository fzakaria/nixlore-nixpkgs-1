From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gren: 0.4.5 -> 0.6.1
Date: Wed, 13 Aug 2025 20:39:01 +0000
Message-ID: <401729.rc2274574581@nixpkgs.nixlore.dev>
In-Reply-To: <401729.patch.9b68f9a958a3@nixpkgs.nixlore.dev>
References: <401729@nixpkgs.nixlore.dev> <401729.patch.9b68f9a958a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401729#discussion_r2274574581
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gren/update.sh b/pkgs/by-name/gr/gren/update.sh
> @@ -1,22 +1,24 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p cabal2nix curl jq
> +#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style

We had removed all `nixfmt` and `nixfmt-rfc-style` from update script shebangs in https://github.com/NixOS/nixpkgs/commit/b68cc636d3d150925699486e3122a1d8da4e4984 on purpose. These are expected to be run from *inside* `nix-shell` in the nixpkgs repo, where the correct formatter is available already.
