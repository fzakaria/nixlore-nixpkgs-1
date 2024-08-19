From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Mon, 19 Aug 2024 19:10:38 +0000
Message-ID: <335682.rc1722234881@nixpkgs.nixlore.dev>
In-Reply-To: <335682.patch.fefeb960682a@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.patch.fefeb960682a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r1722234881
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -47,21 +27,21 @@ cmakeConfigurePhase() {
> [...]
> -    prependToVar cmakeFlags "-DCMAKE_AR=$(command -v $AR)"
> -    prependToVar cmakeFlags "-DCMAKE_RANLIB=$(command -v $RANLIB)"
> -    prependToVar cmakeFlags "-DCMAKE_STRIP=$(command -v $STRIP)"
> +    prependToVar cmakeDefaultFlags "-DCMAKE_CXX_COMPILER=$CXX"
> +    prependToVar cmakeDefaultFlags "-DCMAKE_C_COMPILER=$CC"
> +    prependToVar cmakeDefaultFlags "-DCMAKE_AR=$(command -v $AR)"
> +    prependToVar cmakeDefaultFlags "-DCMAKE_RANLIB=$(command -v $RANLIB)"
> +    prependToVar cmakeDefaultFlags "-DCMAKE_STRIP=$(command -v $STRIP)"

Since you have full control over `cmakeDefaultFlags` (no "user" input via derivations), you don't need to use `prependToVar`. It can always be a bash array, which should make the code much more readable:

```
cmakeDefaultFlags=()

if [ -z "${dontAddPrefix-}" ]; then
  cmakeDefaultFlags+=("-DCMAKE_INSTALL_PREFIX=$prefix")
fi

cmakeDefaultFlags+=(
    # We should set the proper `CMAKE_SYSTEM_NAME`.
    # http://www.cmake.org/Wiki/CMake_Cross_Compiling
    #
    # Unfortunately cmake seems to expect absolute paths for ar, ranlib, and
    # strip. Otherwise they are taken to be relative to the source root of the
    # package being built.
    "-DCMAKE_CXX_COMPILER=$CXX"
    "-DCMAKE_C_COMPILER=$CC"
    "-DCMAKE_AR=$(command -v $AR)"
    "-DCMAKE_RANLIB=$(command -v $RANLIB)"
    "-DCMAKE_STRIP=$(command -v $STRIP)"
....
)
```
