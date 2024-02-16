From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Fri, 16 Feb 2024 22:56:05 +0000
Message-ID: <282401.rc1493055691@nixpkgs.nixlore.dev>
In-Reply-To: <282401.patch.0474c0aff4d9@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.patch.0474c0aff4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1493055691
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -27,13 +46,15 @@ let
> [...]
>              })
>            ({ options, ... }: {
>              key = "nodes.nix-pkgs";
>              config = optionalAttrs (!config.node.pkgsReadOnly) (
>                mkIf (!options.nixpkgs.pkgs.isDefined) {
>                  # TODO: switch to nixpkgs.hostPlatform and make sure containers-imperative test still evaluates.
> -                nixpkgs.system = hostPkgs.stdenv.hostPlatform.system;
> +                nixpkgs.system = hostPlatform.system;

This should probably be the guest system.

Note that this definition only applies when the `pkgs` is not read only - ie we need to construct a new Nixpkgs.
With that in mind, we should not evaluate `pkgsNative.${guestSystem}`, as that Nixpkgs instance will usually not be used.

By improving this definition to use the guest system, we can support darwin as hypervisor for NixOS tests that have overlays, etc.
