From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Tue, 12 Dec 2023 01:42:17 +0000
Message-ID: <273068.rc1423309003@nixpkgs.nixlore.dev>
In-Reply-To: <273068.rc1422900088@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.rc1422900088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1423309003
X-GitHub-Login: tejing1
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

I'm a little hesitant to make everything under the sun configurable. And I have trouble imagining a scenario in which a nested container tech has a problem with this that it wouldn't already have had because it didn't know to pass through `/nix`.
