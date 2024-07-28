From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Sun, 28 Jul 2024 17:49:30 +0000
Message-ID: <317881.rc1694291912@nixpkgs.nixlore.dev>
In-Reply-To: <317881.patch.9d6fe435941f@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev> <317881.patch.9d6fe435941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#discussion_r1694291912
X-GitHub-Login: nevivurn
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

Question, why is go generate needed here? Same in the `preBuild` below.
