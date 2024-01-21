From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Sun, 21 Jan 2024 19:42:48 +0000
Message-ID: <282401.rc1461082652@nixpkgs.nixlore.dev>
In-Reply-To: <282401.patch.0474c0aff4d9@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.patch.0474c0aff4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1461082652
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

We can't "hardcode" a `pkgs` in the default configuration. The default configuration should support all the features of `misc/nixpkgs.nix`, such as `nixpkgs.config`, `nixpkgs.buildPlatform`, etc - ie NixOS needs to call Nixpkgs.

It also happens to break `pkgsReadOnly`:

```nix
nix-repl> testers.runNixOSTest { node.pkgsReadOnly = true; name = "test"; nodes = { machine = { }; }; }
```

This line needs to be moved to a different entrypoint / entrypoints, such as
- `nixosTests`
- `testers.runNixOSTest`
