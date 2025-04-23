From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Wed, 23 Apr 2025 12:49:57 +0000
Message-ID: <399404.rc2055983636@nixpkgs.nixlore.dev>
In-Reply-To: <399404.patch.cf30e2b93983@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev> <399404.patch.cf30e2b93983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#discussion_r2055983636
X-GitHub-Login: Ma27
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

For my own understanding: this isn't needed anymore because pre-built binaries always exist now? I.e. the berry fetcher knows of builds for all platforms because of the missing-hashes.json. Or am I missing something?
