From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Tue, 09 Sep 2025 10:02:55 +0000
Message-ID: <421686.rc2332867788@nixpkgs.nixlore.dev>
In-Reply-To: <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev> <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#discussion_r2332867788
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-full/update.sh b/pkgs/by-name/ty/typst-full/update.sh
> @@ -0,0 +1,33 @@
> [...]
> +#!nix-shell -i bash -p bash
> +
> +set -x
> +
> +currentVersion=$(
> +    nix-instantiate --eval -E "with import ./. {}; typst-full.version or (lib.getVersion typst-full)" \
> +        | tr -d '"'
> +)

```suggestion
currentVersion=$(nix eval --raw --file . typst-full.version)
```
