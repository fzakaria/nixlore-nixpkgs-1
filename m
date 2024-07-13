From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:52:31 +0000
Message-ID: <307068.rc1676925304@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676925304
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-vrf.nix b/nixos/tests/systemd-networkd-vrf.nix
> @@ -16,7 +16,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
>          linkConfig.RequiredForOnline = "no";
>          networkConfig = {
>            Address = "192.168.${toString vlan}.${toString id}/24";
> -          IPForward = "yes";
> +          IPv4Forwarding = "yes";
> +          IPv6Forwarding = "yes";

Unrelated to this PR: `"yes"` and `"no"` in this file would be better as `true` and `false`, as that's more Nix-ish. But it doesn't matter.
