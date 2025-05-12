From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linux-builder: split `create-builder` script
Date: Mon, 12 May 2025 19:01:42 +0000
Message-ID: <406533.rc2085279852@nixpkgs.nixlore.dev>
In-Reply-To: <406533.rc2085267219@nixpkgs.nixlore.dev>
References: <406533@nixpkgs.nixlore.dev> <406533.rc2085267219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406533#discussion_r2085279852
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
> @@ -191,10 +191,21 @@ in
> [...]
> -            KEYS="$(${hostPkgs.nix}/bin/nix-store --add "$KEYS")" ${lib.getExe config.system.build.vm}
>            ''
>          );
>  
> +        run-builder = hostPkgs.writeShellScriptBin "run-builder" (''
> +          set -euo pipefail
> +          KEYS="''${KEYS:-./keys}"
> +          KEYS="$(${hostPkgs.nix}/bin/nix-store --add "$KEYS")" ${lib.getExe config.system.build.vm}

It gets passed as an argument to QEMU: `-virtfs local,path="$KEYS",security_model=mapped-xattr,mount_tag=keys` 

https://github.com/NixOS/nixpkgs/blob/d6842aa9597ffad4d75f2883dfac8f242a6f6825/nixos/modules/profiles/nix-builder-vm.nix#L265-L268

https://github.com/NixOS/nixpkgs/blob/d6842aa9597ffad4d75f2883dfac8f242a6f6825/nixos/modules/virtualisation/qemu-vm.nix#L303-L310
