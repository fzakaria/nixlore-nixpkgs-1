From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Mon, 11 Dec 2023 17:56:54 +0000
Message-ID: <273068.rc1422900088@nixpkgs.nixlore.dev>
In-Reply-To: <273068.patch.ae98f5743e72@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.patch.ae98f5743e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1422900088
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -152,8 +152,8 @@ let
>        fi
>        if [[ -L $i ]]; then
>          symlinks+=(--symlink "$(${coreutils}/bin/readlink "$i")" "$i")
> -      else
> -        ro_mounts+=(--ro-bind-try "$i" "$i")
> +      elif [[ -e $i ]]; then
> +        symlinks+=(--symlink "/.host-etc/''${i#/etc/}" "$i")

I'm not sure how I feel about this. On one hand, this is additional state inside FHSEnvs that can get out of date with the host but OTOH the previous solution probably had bigger issues than that?

Another thing I'm worrying about is that nested containers such as pressuve-vessel might only pass through certain paths under `/` such as `/etc/` but not `/.host-etc/`; breaking all symlinks.
