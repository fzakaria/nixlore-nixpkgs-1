From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Thu, 19 Dec 2024 23:51:58 +0000
Message-ID: <358586.rc1893272763@nixpkgs.nixlore.dev>
In-Reply-To: <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1893272763
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -61,12 +66,83 @@ buildGoModule {
> [...]
> +    tests = {
> +      inherit (nixosTests) caddy;
> +      version = testers.testVersion {
> +        command = "${caddy}/bin/caddy version";
> +        package = caddy;
> +      };
>      };
> +    withPlugins =

Nit, but I think this is very long function to be defined at the body of the derivation. I suggest moving this to `with-plugins.nix` or something and importing the file here.
