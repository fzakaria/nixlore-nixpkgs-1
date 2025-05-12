From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linux-builder: split `create-builder` script
Date: Mon, 12 May 2025 18:52:37 +0000
Message-ID: <406533.rc2085267219@nixpkgs.nixlore.dev>
In-Reply-To: <406533.patch.2263f723c114@nixpkgs.nixlore.dev>
References: <406533@nixpkgs.nixlore.dev> <406533.patch.2263f723c114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406533#discussion_r2085267219
X-GitHub-Login: lf-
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

this doesn't seem right, since nothing receives the value of the KEYS variable
