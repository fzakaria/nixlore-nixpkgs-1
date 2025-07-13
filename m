From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Sun, 13 Jul 2025 20:19:18 +0000
Message-ID: <423933.rc2203512550@nixpkgs.nixlore.dev>
In-Reply-To: <423933.patch.f71277d66db8@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev> <423933.patch.f71277d66db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#discussion_r2203512550
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -439,10 +449,13 @@ lib.makeOverridable (
>            if [ -z "''${dontStrip-}" ]; then
>              installFlagsArray+=("INSTALL_MOD_STRIP=1")
>            fi
> +
> +          installFlagsArray+=("INSTALL_MOD_PATH=''${outputs[modules]}")

This could just be `INSTALL_MOD_PATH=${placeholder "modules"}` in the flags, right? Am I misunderstanding?
