From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Tue, 12 Dec 2023 00:07:17 +0000
Message-ID: <273068.rc1423255803@nixpkgs.nixlore.dev>
In-Reply-To: <273068.rc1422900088@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.rc1422900088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1423255803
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

Yeah, the previous solution had essentially zero capacity to adapt to changes in the host `/etc`. Theoretically if files in `/etc` were modified in place, it would carry through before, but activation never modified files in `/etc` in place anyway for atomicity reasons.

The new solution still can't adapt to a newly created or removed file, just like the previous one, but at least the contents of files will update properly. It's a strict improvement on that front, I believe.

As for pressure-vessel, I would think that would show pretty clearly in testing, for example with any game that accesses the internet, since it would lose `resolv.conf`. I tried refreshing the community map list in a proton game, and it seemed to access the internet ok, so I don't think that's an issue.
