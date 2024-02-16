From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Fri, 16 Feb 2024 22:56:03 +0000
Message-ID: <282401.rc1493055669@nixpkgs.nixlore.dev>
In-Reply-To: <282401.rc1461082652@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.rc1461082652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1493055669
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -24,16 +43,18 @@ let
> [...]
>            ./nixos-test-base.nix
>            { key = "nodes"; _module.args.nodes = config.nodesCompat; }
> -          ({ config, ... }:
> +          ({ config, pkgs, ... }:
>              {
>                virtualisation.qemu.package = testModuleArgs.config.qemu.package;
> +              virtualisation.host.pkgs = hostPkgs;
> +              nixpkgs.pkgs = guestPkgs;

This is still a problem.

I think we should improve the [node.pkgsReadOnly](https://nixos.org/manual/nixos/stable/#test-opt-node.pkgsReadOnly) option so that its default is not `options.node.pkgs.isDefined` but something like `options.node.pkgs.highestPrio != optionDefaultPrio`. That way the test framework can provide a default guest package set without affecting `node.pkgsReadOnly`'s default.
