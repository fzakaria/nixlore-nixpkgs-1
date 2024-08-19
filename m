From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Mon, 19 Aug 2024 20:14:03 +0000
Message-ID: <335682.rc1722299190@nixpkgs.nixlore.dev>
In-Reply-To: <335682.rc1722238098@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.rc1722238098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r1722299190
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -93,38 +73,64 @@ cmakeConfigurePhase() {
> [...]
> +        mkdir -p "$cmakeBuildDir"
> +        cd "$cmakeBuildDir"
> +        : ${cmakeDir:=..}
> +    else
> +        : ${cmakeDir:=.}
> +    fi
> +
> +    genCmakeDefaultFlags

We could get most flags after `pkgs/stdenv/generic/setup.sh` and `pkgs/build-support/setup-hooks/multiple-outputs.sh` are sourced, but there is one exception:

```
"-DCMAKE_INSTALL_DOCDIR=${!outputDoc}/share/doc/${shareDocName}"
```

And `shareDocName` is extracted from the `CMakeList.txt` file.

As `CMakeList.txt` could be modified during `patchPhase` and at the beginning of `cmakeConfigurePhase`, we need to wait after all those patches and fixes to get `CMAKE_INSTALL_DOCDIR`.

Besides, would `multiple-outputs.sh` always be sourced before this setup hook?
