From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped-all-targets: per-target gas
Date: Fri, 30 May 2025 12:33:41 +0000
Message-ID: <394294.rc2115845642@nixpkgs.nixlore.dev>
In-Reply-To: <394294.rc2115837283@nixpkgs.nixlore.dev>
References: <394294@nixpkgs.nixlore.dev> <394294.rc2115837283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394294#discussion_r2115845642
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -38,6 +38,34 @@ let
> [...]
> +    stdenv.targetPlatform.config
> +    "aarch64-unknown-linux-gnu"
> +    "alpha-unknown-linux-gnu"
> +    "arm-unknown-linux-gnu"
> +    "avr-unknown-linux-gnu"
> +    "cris-unknown-linux-gnu"
> +    "hppa-unknown-linux-gnu"
> +    "i386-unknown-linux-gnu"

Do they behave identically? For compiler targets `i386-*` would usually avoid generating `i686-*`‐only instructions, but is that relevant for an assembler?

If they aren’t identical, perhaps we should have both. If they are, it seems like the spirit of “all targets” might be to symlink one to the other, since they’re not necessarily identical outside of `gas`?
