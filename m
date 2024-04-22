From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/qemu-vm: add option to specify security model to use for a shared directory
Date: Mon, 22 Apr 2024 03:51:34 +0000
Message-ID: <287821.rc1574090480@nixpkgs.nixlore.dev>
In-Reply-To: <287821.patch.cb46e6864bec@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev> <287821.patch.cb46e6864bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821#discussion_r1574090480
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1091,9 +1103,12 @@ in
> [...]
>          source = builtins.storeDir;
>          target = "/nix/store";
> +        securityModel = "none";
>        };
>        xchg = {
>          source = ''"$TMPDIR"/xchg'';
> +        securityModel = "none";
> +        securityModel = "none";

seems like it was added twice here, instead of to `virtualisation.sharedDirectories.shared` and `virtualisation.sharedDirectories.certs`
