From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Sun, 28 Jul 2024 21:47:10 +0000
Message-ID: <317881.rc1694342535@nixpkgs.nixlore.dev>
In-Reply-To: <317881.rc1694291912@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev> <317881.rc1694291912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#discussion_r1694342535
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -27,53 +30,124 @@ buildGoModule {
> [...]
> +        modBuildPhase = ''
> +          for module in ${toString (attrsToModules caddyModules)}; do
> +            sed -i "/standard/a _ \"$module\"" ./cmd/caddy/main.go
> +          done
> +          for plugin in ${toString (attrsToSources caddyModules)}; do
> +            go get $plugin
> +          done
> +          go generate

`go generate` isn't needed at all! Thank you! I removed it.
