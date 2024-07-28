From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Sun, 28 Jul 2024 17:47:07 +0000
Message-ID: <317881.rc1694291536@nixpkgs.nixlore.dev>
In-Reply-To: <317881.patch.9d6fe435941f@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev> <317881.patch.9d6fe435941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#discussion_r1694291536
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -27,53 +30,124 @@ buildGoModule {
> [...]
> -    inherit (nixosTests) caddy;
> -    version = testers.testVersion {
> -      command = "${caddy}/bin/caddy version";
> -      package = caddy;
> -    };
> -  };
> +  nativeBuildInputs = [
> +    gnused

gnused shouldn't be necessary for non-extended caddy. Even in the `withPlugins` case, it doesn't seem strictly necessary (builds fine without it) though I don't know whether if it's best practice to include it anyway.
