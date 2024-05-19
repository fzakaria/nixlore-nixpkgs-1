From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Sun, 19 May 2024 18:41:14 +0000
Message-ID: <312887.rc1606083284@nixpkgs.nixlore.dev>
In-Reply-To: <312887.rc1606061460@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev> <312887.rc1606061460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887#discussion_r1606083284
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/share-jvm/hook.sh b/pkgs/by-name/sh/share-jvm/hook.sh
> @@ -0,0 +1,12 @@
> [...]
> +
> +shareJvm() {
> +    if [ "${dontShareJvm-}" = 1 ]; then return; fi
> +
> +    if [ ! -d "${!outputBin:?}" ]; then return; fi
> +
> +    mkdir -p "${!outputBin:?}/share/jvm"
> +    ln -fs "${!outputBin:?}" "${!outputBin:?}/share/jvm/${name}"

> @rhendric can you enlighten me regarding the FIXME?

:sweat_smile: I have no idea what, if anything, is wrong with linking `/lib`; looks like an @edolstra -ism.

A theory is that, since the [file referenced](https://github.com/NixOS/nixpkgs/blob/40c21be908c26dc2b1bc749cde92f46cac92a3a2/nixos/modules/config/debug-info.nix) refers to wanting to link a specific subpath under `/lib`, if the `/lib` entry were to be removed for some reason it would still be correct to add `/lib/jvm` back in.
