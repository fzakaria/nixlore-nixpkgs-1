From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add support for XDP setups
Date: Fri, 09 Feb 2024 01:28:50 +0000
Message-ID: <286596.rc1483775070@nixpkgs.nixlore.dev>
In-Reply-To: <286596.rc1483740344@nixpkgs.nixlore.dev>
References: <286596@nixpkgs.nixlore.dev> <286596.rc1483740344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286596#discussion_r1483775070
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -142,7 +141,35 @@ let
>  in {
>    options = {
>      services.knot = {
> -      enable = mkEnableOption (lib.mdDoc "Knot authoritative-only DNS server");
> +      enable = mkEnableOption "Knot authoritative-only DNS server";
> +
> +      enableXDP = mkOption {

As long as we allow `settingsFile` this option can be used to relax the system hardening as required for XDP to be set up.
