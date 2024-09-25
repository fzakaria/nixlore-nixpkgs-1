From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: Ensure 9pnet_virtio module is loaded for shared dirs
Date: Wed, 25 Sep 2024 21:36:45 +0000
Message-ID: <343574.rc1776020831@nixpkgs.nixlore.dev>
In-Reply-To: <343574.rc1775410109@nixpkgs.nixlore.dev>
References: <343574@nixpkgs.nixlore.dev> <343574.rc1775410109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343574#discussion_r1776020831
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1045,7 +1045,8 @@ in
>  
>      boot.initrd.availableKernelModules =
>        optional (cfg.qemu.diskInterface == "scsi") "sym53c8xx"
> -      ++ optional (cfg.tpm.enable) "tpm_tis";
> +      ++ optional (cfg.tpm.enable) "tpm_tis"
> +      ++ optional  (cfg.sharedDirectories != {}) "9pnet_virtio";

Ah, fair point. I'll fix, test, and merge.
