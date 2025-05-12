From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linux-builder: split `create-builder` script
Date: Mon, 12 May 2025 19:02:40 +0000
Message-ID: <406533.rc2085281100@nixpkgs.nixlore.dev>
In-Reply-To: <406533.rc2085268254@nixpkgs.nixlore.dev>
References: <406533@nixpkgs.nixlore.dev> <406533.rc2085268254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406533#discussion_r2085281100
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
> @@ -191,10 +191,21 @@ in
> [...]
> +          KEYS="''${KEYS:-./keys}"
> +          KEYS="$(${hostPkgs.nix}/bin/nix-store --add "$KEYS")" ${lib.getExe config.system.build.vm}
> +        '');
> +
> +        script = hostPkgs.writeShellScriptBin "create-builder" (''
> +          set -euo pipefail
> +          ${lib.getExe add-keys}
> +          ${lib.getExe run-builder}

Maybe? Could be a `buildEnv` or whatnot. This is easy and works well, though.
