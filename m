From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Wed, 23 Apr 2025 13:45:51 +0000
Message-ID: <399404.rc2056099073@nixpkgs.nixlore.dev>
In-Reply-To: <399404.rc2055983636@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev> <399404.rc2055983636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#discussion_r2056099073
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -129,22 +101,7 @@ buildGoModule rec {
> [...]
>      GOARCH= CGO_ENABLED=0 go generate ./public/app/plugins/gen.go
> -    # Setup node_modules
> -    export HOME="$(mktemp -d)"
> -
> -    # Help node-gyp find Node.js headers
> -    # (see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#pitfalls-javascript-yarn2nix-pitfalls)
> -    mkdir -p $HOME/.node-gyp/${nodejs.version}
> -    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion

node-gyp still needs to run, but this is done in yarnBerryConfigHook automatically by setting npm_config_nodedir and npm_config_node_gyp, (inspired by how npmConfigHook does it)
