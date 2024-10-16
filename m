From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: Downgrade Go to 1.22 until upstream supports 1.23
Date: Wed, 16 Oct 2024 00:51:29 +0000
Message-ID: <348925.c2415416199@nixpkgs.nixlore.dev>
In-Reply-To: <348925@nixpkgs.nixlore.dev>
References: <348925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348925#issuecomment-2415416199
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Less changes to files.

A +3 -1 delta in one file vs. a +2 -2 delta in another file is not a significant difference, and certainly not an improvement.

> it's just [the](https://github.com/NixOS/nixpkgs/commit/1b1ad08cdbe5b1ae487d246f969041a372ac7484) [status](https://github.com/NixOS/nixpkgs/commit/29a0baf70778b476c5c4e0dcfd5bc0cc425d8782) [quo](https://github.com/NixOS/nixpkgs/commit/e3675ab2ecc0a1e5bda53f25241a9c1c10c4df83).

That is not representative of the status quo. I count 41 uses of `buildGo122Module` and `buildGo123Module` in individual packages:
```
pkgs/applications/networking/cluster/nomad/default.nix
pkgs/applications/networking/cluster/terraform-providers/default.nix
pkgs/applications/networking/filebrowser/default.nix
pkgs/applications/networking/ktailctl/default.nix
pkgs/applications/terminal-emulators/kitty/default.nix
pkgs/by-name/ag/agebox/package.nix
pkgs/by-name/gi/git-spice/package.nix
pkgs/by-name/gi/gitea-actions-runner/package.nix
pkgs/by-name/gl/glab/package.nix
pkgs/by-name/gl/glasskube/package.nix
pkgs/by-name/ho/homebox/package.nix
pkgs/by-name/kc/kcl/package.nix
pkgs/by-name/ke/keep-sorted/package.nix
pkgs/by-name/ku/kubelogin-oidc/package.nix
pkgs/by-name/lo/local-ai/package.nix
pkgs/by-name/na/nak/package.nix
pkgs/by-name/na/navidrome/package.nix
pkgs/by-name/op/openapi-changes/package.nix
pkgs/by-name/po/pomerium/package.nix
pkgs/by-name/pw/pwru/package.nix
pkgs/by-name/re/resticprofile/package.nix
pkgs/by-name/sc/screego/package.nix
pkgs/by-name/si/siyuan/package.nix
pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
pkgs/by-name/ta/tailscale-nginx-auth/package.nix
pkgs/by-name/te/telegraf/package.nix
pkgs/by-name/wa/wakapi/package.nix
pkgs/development/compilers/go/1.22.nix
pkgs/development/compilers/go/1.23.nix
pkgs/development/tools/golangci-lint/default.nix
pkgs/development/tools/gotemplate/default.nix
pkgs/os-specific/linux/fan2go/default.nix
pkgs/servers/monitoring/grafana-agent/default.nix
pkgs/servers/monitoring/grafana/default.nix
pkgs/servers/monitoring/mimir/default.nix
pkgs/servers/monitoring/sensu-go/default.nix
pkgs/servers/tracing/tempo/default.nix
pkgs/servers/traefik/default.nix
pkgs/servers/webdav/default.nix
pkgs/tools/security/certinfo/default.nix
pkgs/tools/text/d2/default.nix
```
compared to 20 overrides using `buildGo122Module` and `buildGo123Module` in `all-packages.nix`.

Moreover, leaving the change in `teleport/generic.nix` is more likely to remind the maintainers that they can revert it once upstream supports 1.23.

So if those are the best arguments one way or the other, I’m going to leave it like this.
