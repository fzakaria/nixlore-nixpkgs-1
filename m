From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Sun, 24 Nov 2024 08:04:42 +0000
Message-ID: <358586.rc1855389768@nixpkgs.nixlore.dev>
In-Reply-To: <358586.rc1855324358@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.rc1855324358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1855389768
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -61,12 +65,53 @@ buildGoModule {
> [...]
> +      inherit (nixosTests) caddy;
> +      version = testers.testVersion {
> +        command = "${caddy}/bin/caddy version";
> +        package = caddy;
> +      };
>      };
> +    withPlugins =
> +      { plugins

I have added an assertion (using the first non-versioned plugin as an example).
