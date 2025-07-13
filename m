From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Sun, 13 Jul 2025 12:22:15 +0000
Message-ID: <423933.rc2203372792@nixpkgs.nixlore.dev>
In-Reply-To: <423933.patch.f71277d66db8@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev> <423933.patch.f71277d66db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#discussion_r2203372792
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -439,10 +449,14 @@ lib.makeOverridable (
>            if [ -z "''${dontStrip-}" ]; then
>              installFlagsArray+=("INSTALL_MOD_STRIP=1")
>            fi
> +
> +          modulesOutput=$(jq --raw-output '.outputs.modules' $NIX_ATTRS_JSON_FILE)

Is this necessary? `${outputs[modules]}` should work directly when `__structuredAttrs` is set. I would rather avoid the `jq` dependency here if we already get it natively.
