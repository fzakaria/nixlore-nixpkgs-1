From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: Ensure 9pnet_virtio module is loaded for shared dirs
Date: Wed, 25 Sep 2024 15:00:31 +0000
Message-ID: <343574.rc1775410109@nixpkgs.nixlore.dev>
In-Reply-To: <343574.patch.4e54d109121d@nixpkgs.nixlore.dev>
References: <343574@nixpkgs.nixlore.dev> <343574.patch.4e54d109121d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343574#discussion_r1775410109
X-GitHub-Login: nikstur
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

We already do this in the guest profile: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/qemu-guest.nix
