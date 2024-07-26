From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Fri, 26 Jul 2024 09:33:48 +0000
Message-ID: <317881.rc1692779270@nixpkgs.nixlore.dev>
In-Reply-To: <317881.rc1692620326@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev> <317881.rc1692620326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#discussion_r1692779270
X-GitHub-Login: Nanotwerp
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

Thank you for the suggestion! I [restructured](https://github.com/NixOS/nixpkgs/pull/317881/commits/a5d4c4dd7b6f7b84e5000344070e1023a7ba53e0) the code to change its scoping so that `caddy.withPlugins` inherits from the outer scope. For some reason, though, this doesn't seem to fix `overrideAttrs` done on `caddy` when `caddy.withPlugins` is used. Would you suggest I add documentation that recommends using `overrideAttrs` on `caddy.withPlugins` instead of on `caddy` when deriving `caddy-with-plugins`?
