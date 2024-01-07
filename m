From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: announce removal of `buildFlags` and `buildFlagsArray`
Date: Sun, 07 Jan 2024 15:05:51 +0000
Message-ID: <279391.c1880084551@nixpkgs.nixlore.dev>
In-Reply-To: <279391@nixpkgs.nixlore.dev>
References: <279391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279391#issuecomment-1880084551
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested the tree-wide cleanup by cherry-picking it on top of master and running `nixpkgs-review rev HEAD`:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  31 packages built:

- adb-sync
- blockbook
- corerad
- fishPlugins.wakatime-fish
- gcsfuse
- git-town
- gitbatch
- go-mtpfs
- goconvey
- google-cloud-bigtable-tool
- google-cloud-sql-proxy
- gucci
- ignite
- incus
- incus-unwrapped
- infracost
- lnd
- lxd
- lxd-unwrapped
- massren
- podman-tui
- prometheus-graphite-exporter
- prometheus-mysqld-exporter
- pulsarctl
- pulumi
- skeema
- sunpaper
- traefik
- trickster
- wakatime
- wallutils

I've also ensured the ldflags injection still works correct for the affected packages:
```
$ result/bin/traefik version
Version:      2.10.7
Codename:     cheddar
Go version:   go1.21.5
Built:        I don't remember exactly
OS/Arch:      linux/amd64

$ result/bin/pulsarctl --version
Release Version: 2.11.1.3
Git Commit Hash: v2.11.1.3
Git Branch: None
UTC Build Time: None
Go Version: go1.21.5

$ result/bin/corerad --version
flag provided but not defined: -version
CoreRAD v1.2.2 (2023-04-25)
```
