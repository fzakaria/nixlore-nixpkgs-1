From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Sun, 13 Jul 2025 16:45:22 +0000
Message-ID: <423933.rc2203462352@nixpkgs.nixlore.dev>
In-Reply-To: <423933.rc2203373009@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev> <423933.rc2203373009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#discussion_r2203462352
X-GitHub-Login: emilazy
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

Oh, sorry. I meant the DTBs path. I think switching to `placeholder` is necessary for structured attributes, at least for some variables, though I guess in this case it's Make interpreting them so it should be fine.
