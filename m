From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Fri, 26 Jul 2024 04:54:38 +0000
Message-ID: <324911.rc1692511165@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1692511165
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -1,213 +1,739 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = pkgs.stdenv.isx86_64;
> +        message = "Xen is currently not supported on ${pkgs.stdenv.hostPlatform.system}";
> +      }
> +      {
> +        assertion = cfg.efi.enable == config.boot.loader.systemd-boot.enable;
> +        message = "Xen currently does not support EFI boot on bootloaders that are not systemd-boot";

I can't, because I have no idea, and Trenchboot might as well be a fantasy at this point in time. Your best bet, if you really need it, is to start the work on Xen support for Lanzaboote yourself, and see if signing the EFI just magically works.
