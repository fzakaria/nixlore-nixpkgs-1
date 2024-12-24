From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Tue, 24 Dec 2024 17:04:35 +0000
Message-ID: <358586.rc1896878820@nixpkgs.nixlore.dev>
In-Reply-To: <358586.rc1893272763@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.rc1893272763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1896878820
X-GitHub-Login: vincentbernat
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

Done, moved to `plugins.nix` and use of `callPackage`. I think this is the right way, but maybe I should inherit more stuff?
