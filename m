From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linux-builder: split `create-builder` script
Date: Mon, 12 May 2025 22:27:19 +0000
Message-ID: <406533.rc2085621385@nixpkgs.nixlore.dev>
In-Reply-To: <406533.rc2085268254@nixpkgs.nixlore.dev>
References: <406533@nixpkgs.nixlore.dev> <406533.rc2085268254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406533#discussion_r2085621385
X-GitHub-Login: winterqt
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

> idk how the trivial builders enable doing this easily though

A tad annoying with the trivial builders AFAICT. Doable, yeah, but would be more complex than this. Given the context, it's *probably* not worth the effort to fix it at this time.
