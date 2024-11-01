From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Fri, 01 Nov 2024 19:56:30 +0000
Message-ID: <351010.rc1826242407@nixpkgs.nixlore.dev>
In-Reply-To: <351010.rc1825266242@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev> <351010.rc1825266242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#discussion_r1826242407
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -310,12 +310,28 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
> [...]
>        url = "https://src.fedoraproject.org/rpms/mingw-python3.git";
> -      rev = "45c45833ab9e5480ad0ae00778a05ebf35812ed4"; # for python 3.11.5 at the time of writing.
> -      sha256 = "sha256-KIyNvO6MlYTrmSy9V/DbzXm5OsIuyT/BEpuo7Umm9DI=";
> +      rev = "3edecdbfb4bbf1276d09cd5e80e9fb3dd88c9511"; # for python 3.11.9 at the time of writing.
> +      hash = "sha256-kpXoIHlz53+0FAm/fK99ZBdNUg0u13erOr1XP2FSkQY=";
>      };
> -  in [
> -    "${mingw-patch}/*.patch"

Doing a `git bisect` between the current head of master and the one you linked above (ignoring the failures from `mpdecimal` being flagged non-Windows) brings me to this commit:
```
commit 6c04557835ebfd0fa90dd5037b7422a9d4300a81 (HEAD)
Merge: fba309020fb2 fe944df56f83
Author: Vladimír Čunát <v@cunat.cz>
Date:   Sun Oct 13 09:45:55 2024 +0200

    staging-next 2024-09-21 (#343421)
```
That doesn't seem like such a very helpful commit. I did run the bisect with `--first-parent`.
