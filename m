From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-aoc: init at 0.3.8
Date: Sat, 07 Dec 2024 22:13:13 +0000
Message-ID: <362859.rc1874572012@nixpkgs.nixlore.dev>
In-Reply-To: <362859.patch.e07423c1c28c@nixpkgs.nixlore.dev>
References: <362859@nixpkgs.nixlore.dev> <362859.patch.e07423c1c28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362859#discussion_r1874572012
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-aoc/package.nix b/pkgs/by-name/ca/cargo-aoc/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "gobanos";
> +    repo = "cargo-aoc";
> +    rev = version;
> +    hash = "sha256-k9Lm91+Bk6EC8+KfEXhSs4ki385prZ6Vbs6W+18aZSI=";
> +  };
> +
> +  cargoHash = "sha256-DKP9YMbVojK7w5pkX/gok4PG6WUjhqUdvTwSir05d0s=";
> +

```suggestion

  cargoBuildFlags = [
    "--package"
    "cargo-aoc"
  ];
  cargoTestFlags = cargoBuildFlags;

```
We only need to build the main binary's crate here
