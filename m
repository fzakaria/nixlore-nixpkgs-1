From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: do not quote $@ into a single argument
Date: Thu, 17 Apr 2025 18:59:16 +0000
Message-ID: <399432.rc2049495499@nixpkgs.nixlore.dev>
In-Reply-To: <399432.rc2049100862@nixpkgs.nixlore.dev>
References: <399432@nixpkgs.nixlore.dev> <399432.rc2049100862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399432#discussion_r2049495499
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -311,7 +311,7 @@ let
>          ${drivesCmdLine config.virtualisation.qemu.drives} \
>          ${concatStringsSep " \\\n    " config.virtualisation.qemu.options} \
>          $QEMU_OPTS \
> -        "$@"
> +        $@

You are right, on further inspection that does not cause a problem that I thought I had, but it is strange to quote `$@` but not `$QEMU_OPTS`.
