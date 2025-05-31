From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Sat, 31 May 2025 00:26:53 +0000
Message-ID: <398727.rc2116901739@nixpkgs.nixlore.dev>
In-Reply-To: <398727.rc2115951064@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.rc2115951064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2116901739
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -147,172 +147,161 @@ let
> [...]
> -      license = with lib.licenses; [
> -        mit
> -        ncsa
> -      ];
> -    };
> -  }
> -  // (
> -    if (lib.versionOlder release_version "16" || lib.versionAtLeast release_version "17") then

It appears to be an artifact of how the different libcxx derivations were merged in https://github.com/NixOS/nixpkgs/pull/303449.

* LLVM 16 set `sourceRoot` to `libcxx-src-16.0.6/runtimes`;
* LLVM 14 and 15 modify `libcxx/src/CMakeLists.txt` then does `cd runtimes` from `sourceRoot`; and
* LLVM 12, 13, 17, 18, git just does `cd runtimes` from `sourceRoot`.

The end result is that `$PWD` is `${src.name}/runtimes` at the start of configure phase.

I dropped the conditional to align LLVM 16 with the other versions, but it’s not strictly necessary for 95eada18c5fb5999a67de080fd82ed0485c060c7. However, I find nested version conditions to be hard to read, so I’d like to keep it as an improvement to readability.
