From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Tue, 15 Apr 2025 01:29:15 +0000
Message-ID: <398727.rc2043287989@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2043287989
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -134,52 +165,73 @@ let
> [...]
> +        substitutions = [
> +          "--subst-var-by"
> +          "libcxxabi-build-support"
> +          darwin.libcxxabi.build-support
> +        ];
> +      })
> +      # libc++ 19+ do not support reexporting symbols from the system libc++abi, but support can be trivially restored.
> +      ++ lib.optional (lib.versionAtLeast release_version "19") ./libcxx-reexport-libcxxabi-symbols.patch

I think this is where `getVersionFile` can be useful.
