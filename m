From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Mon, 18 Dec 2023 00:23:04 +0000
Message-ID: <274565.c1859345107@nixpkgs.nixlore.dev>
In-Reply-To: <274565@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#issuecomment-1859345107
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you clarify exactly what this PR is meant to enable? i tried `nix build '.#pkgsCross.aarch64-multiplatform.hare'`, and it still fails:
> 
> ```
> Error: unknown configure option --build=x86_64-unknown-linux-gnu
> ```
> 
> same with `harec`.

The error here is that `stdenv.mkDerivation` is passing an unknown option to `harec`'s config script `--build`. Actually, both `--build` and `--host` is being passed to it, since `[ "build" "host" ]` are the default values of `configurePlatforms` when cross-compiling. Setting it to `[ ]` fixes the problem.

But, by doing that, we have another problem: We are going to have a toolchain for the `buildPlatform` with the exception of `qbe`, which is built for the `hostPlatform`; so, when the configure script tries to find it by running `qbe -h`, it will not, since it cannot run the binary for such architecture.

> is it specifically enabling cross compilation from non-x86_64 hosts?

I think the PR name ended up being misleading: The cross-compilation being enabled is the one for the `Hare` binary itself outside of `nixpkgs`. So if one wishes to pull up a `nix-shell` with `hare` on it, there will be no need to configure the toolchain for other platforms.

To enable cross-compilation on `nixpkgs` for `Hare` packages, we must find a way to set the `-a` flag. Some packages have a `HAREFLAGS` make variable for it, but it is not enforceable. Perhaps this would be the moment to create a `buildHarePackage` derivation. It could:

1. Set `HARECACHE`, avoiding the need of packages to do it manually;
2. replace the `hare` command on the shell with something like this to allow cross-compilation to work:
    ```bash
    declare -r harecmd="${1}"
    declare -a newargs
    shift
    # Remove any mention of the `-a` flag, setting it latter according to
    # the `hostPlatform`.
    while [[ -n "${1}" ]]; do
      case "${1}" in
        -a?*) shift ;;
        -a) ;;
        *) newargs+=("${1}") ;;
      esac
      shift
    done
    [[ "${harecmd}" == "build" ]] && arch=@arch@ || arch=""
    hare "${harecmd}" ${arch:+-a${arch} "${newargs[@]}"
    ```
