From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 25 Jul 2024 00:21:08 +0000
Message-ID: <324911.rc1690615341@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1690615341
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

Yes. Lanzaboote doesn't "provide secure-boot capability for systemd-boot"; it's an entirely new UEFI stub, and it requires patching to work with Xen's edge case.

Aside from that, Secure Boot for Xen in general is a whole other [can](https://www.youtube.com/watch?v=A_IhKjK7EgA) of [worms](https://github.com/tklengyel/xen-uefi) - one that is, in practice, extremely difficult to implement. If I do get to work on securing Xen's boot process, it probably won't be through Secure Boot, but through [Trenchboot](https://trenchboot.org/) or some other trusted boot process.
