From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Tue, 12 Dec 2023 00:58:15 +0000
Message-ID: <273068.rc1423282429@nixpkgs.nixlore.dev>
In-Reply-To: <273068.rc1422900088@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.rc1422900088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1423282429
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

I believe that you tested pressure-vessel, I'm just worrying about situations similar to it. Should have been clearer on the wording.

Perhaps this should be opt-out.
