From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: do not quote $@ into a single argument
Date: Thu, 17 Apr 2025 14:36:07 +0000
Message-ID: <399432.rc2049100862@nixpkgs.nixlore.dev>
In-Reply-To: <399432.patch.1f0e56497129@nixpkgs.nixlore.dev>
References: <399432@nixpkgs.nixlore.dev> <399432.patch.1f0e56497129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399432#discussion_r2049100862
X-GitHub-Login: alyssais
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

`"$@"` is special syntax in shell. It does not combine the arguments into a single argument.
