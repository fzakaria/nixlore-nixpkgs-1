From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Sat, 20 Apr 2024 11:20:39 +0000
Message-ID: <305348.rc1573252112@nixpkgs.nixlore.dev>
In-Reply-To: <305348.rc1573212135@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.rc1573212135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1573252112
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise/default.nix b/pkgs/development/libraries/rnnoise/default.nix
> @@ -1,16 +1,27 @@
> [...]
> +{ stdenv, lib, fetchFromGitHub, fetchurl, autoreconfHook }:
>  
>  stdenv.mkDerivation (rec {
>    pname = "rnnoise";
> -  version = "2021-01-22";
> +  version = "0.2";
>  
>    src = fetchFromGitHub {

Pulling both as mirrors isn’t “extravagant”--it is resilient. MS GitHub goes down all the time as do other servers. More packages _should_ have mirrors & some we do see in Nixpkgs do have multiple mirrors: `curl`, `zip`, `xterm`, `texlive`, `mksh`, `zlib`, `kexec-tools`, `lynx`, `tor-browser`, `paratype`, `live555`, `nvidia-x11`, `devmem2`, `xa`, `lvm2`, `hpsa`, `ps-tree`, `intel-ocl`, `gprolog`, `latencytop`, `cernlib`, `bazel`, `apktool`, `adns`, `mpfr`, `soupault`, `boost`, `isl`, `botan`, `gmp`, `mesa`, `gle`, `mawk`, `diffstat`, `tptp`, `netrw`, `abduco`, `dvtm`, all of `rocm-modules`… etc.

The only thing that is required switching from a specific fetcher to the more generic `fetchzip` + `urls` & listing *both* places the code can be fetcher where the tag version will be the same so nothing fancy needs to be done. Should a mirror be down when fetched, it Nix can fail over to the next mirror. The reason “seems to be pretty up to date” is the auto mirroring from the primary instance which if that connection fails, the primary instance will be ahead (hence choosing it first in the list). There would be no change to the update script either since the tag names would be the same.
