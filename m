From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Mon, 04 Nov 2024 08:43:54 +0000
Message-ID: <351010.rc1827375543@nixpkgs.nixlore.dev>
In-Reply-To: <351010.rc1825266242@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev> <351010.rc1825266242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#discussion_r1827375543
X-GitHub-Login: wolfgangwalther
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

Feature-wise, this might have been a case for #335579, although the new comment "The other patches in that repo are already applied to 3.11.10" kind of supports the position that "applying all patches from a repo without explicitly naming them" might not be a such a good idea to start with.

---

Looking through nixpkgs to see whether other cases might be affected. Seems like all other uses of `*.patch` are like this instead:
```
postPatch = ''
  for patchfile in ".../*.patch"; do
    patch -p1 < $patchfile
  done
'';
```
This might have been the better pattern to begin with. I am surprised that the `patches` argument seemed to support globs at all.

The breakage seemed to start because we `set -o noglob` in `concatTo`. Sometime earlier, we changed a lot of places to use `concatTo`, including code dealing with `patches`. That seems to explain it. I will go through those changes to see whether anything else might be affected.
