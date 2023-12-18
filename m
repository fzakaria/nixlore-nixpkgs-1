From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc*Binary: add missing #! patch
Date: Mon, 18 Dec 2023 17:39:43 +0000
Message-ID: <275210.rc1430467524@nixpkgs.nixlore.dev>
In-Reply-To: <275210.patch.49116a8fb64d@nixpkgs.nixlore.dev>
References: <275210@nixpkgs.nixlore.dev> <275210.patch.49116a8fb64d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275210#discussion_r1430467524
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
> @@ -236,6 +236,7 @@ stdenv.mkDerivation rec {
>      ''
>        patchShebangs ghc-${version}/utils/
>        patchShebangs ghc-${version}/configure
> +      patchShebangs ghc-${version}/inplace/bin

Sorry, I should have been clearer here. In some situation means that this directory doesn't exist on some platforms (i.e. x86_64-darwin), so it may only be executed conditionally.

```suggestion
      test -d ghc-${version}/inplace/bin && \
        patchShebangs ghc-${version}/inplace/bin
```
