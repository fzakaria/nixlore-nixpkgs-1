From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.9.11 -> 1.9.12
Date: Sat, 09 Mar 2024 18:01:34 +0000
Message-ID: <283568.rc1518635038@nixpkgs.nixlore.dev>
In-Reply-To: <283568.rc1518632455@nixpkgs.nixlore.dev>
References: <283568@nixpkgs.nixlore.dev> <283568.rc1518632455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283568#discussion_r1518635038
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -16,6 +16,7 @@ let
>      "fwupd/fwupd.conf" = {
>        source = format.generate "fwupd.conf" {
>          fwupd = cfg.daemonSettings;
> +      } // lib.optionalAttrs (lib.length (lib.attrNames cfg.uefiCapsuleSettings) != 0) {

Ouch! Thanks for fixing that!
