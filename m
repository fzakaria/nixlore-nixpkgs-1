From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Sat, 21 Sep 2024 12:25:55 +0000
Message-ID: <323617.rc1769548192@nixpkgs.nixlore.dev>
In-Reply-To: <323617.rc1677172694@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev> <323617.rc1677172694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#discussion_r1769548192
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/siyuan.nix b/nixos/modules/services/web-apps/siyuan.nix
> @@ -0,0 +1,83 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

See https://github.com/NixOS/nixpkgs/issues/208242

Top-level `with lib;` was widely used in the past, but is in the process of being phased out of usage. (Though, as you may have seen, not all occurrences have been replaced yet)

An alternative would be to use `lib.` before everything, e.g: `lib.mkOption` instead of `mkOption`.
