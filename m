From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Sun, 28 Jul 2024 18:11:39 +0000
Message-ID: <317881.rc1694294872@nixpkgs.nixlore.dev>
In-Reply-To: <317881.rc1692620326@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev> <317881.rc1692620326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#discussion_r1694294872
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -61,11 +64,58 @@ buildGoModule {
> [...]
> +    withPlugins =
> +      {
> +        caddyModules,
> +        vendorHash ? lib.fakeHash,
> +      }:
> +      buildGoModule {
> +        pname = "${caddy.pname}-with-plugins";
> +        inherit (caddy)

Getting it to work correctly with `overrideAttrs` will probably require something like the `finalAttrs` pattern for `buildGoModule`, which we don't have yet. Unsure on the docs mention.
