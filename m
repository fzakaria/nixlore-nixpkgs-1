From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Sun, 13 Jul 2025 16:01:59 +0000
Message-ID: <423933.rc2203436164@nixpkgs.nixlore.dev>
In-Reply-To: <423933.rc2203373009@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev> <423933.rc2203373009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#discussion_r2203436164
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -337,15 +342,20 @@ lib.makeOverridable (
> [...]
> -          [
> -            "INSTALL_PATH=$(out)"
> -          ]
> -          ++ (optional isModular "INSTALL_MOD_PATH=$(out)")
> +          [ "INSTALL_PATH=${placeholder "out"}" ]
>            ++ optionals buildDTBs [
>              "dtbs_install"
>              "INSTALL_DTBS_PATH=$(out)/dtbs"

How is it incorrect? Does `placeholder` not work with `__structuredAttrs`? Regardless, the change to `placeholder` here is on a piece of code technically not handled by the intended change of my PR, so I will change back to the `$(out)` style.
