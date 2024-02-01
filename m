From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-userenv-bubblewrap: Bind symlinks as symlinks in `/etc`
Date: Thu, 01 Feb 2024 10:01:45 +0000
Message-ID: <267504.rc1474160656@nixpkgs.nixlore.dev>
In-Reply-To: <267504.patch.1f2d29730413@nixpkgs.nixlore.dev>
References: <267504@nixpkgs.nixlore.dev> <267504.patch.1f2d29730413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267504#discussion_r1474160656
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -141,7 +141,11 @@ let
>          if [[ $path == '/fonts' || $path == '/ssl' ]]; then
>            continue
>          fi
> -        ro_mounts+=(--ro-bind "$i" "/etc$path")
> +        if [[ -L $i ]]; then
> +          symlinks+=(--symlink "$(${coreutils}/bin/readlink "$i")" "/etc$path")
> +        else
> +          ro_mounts+=(--ro-bind "$i" "/etc$path")

is it possible that we always use `--symlink`, what would be the downside?
