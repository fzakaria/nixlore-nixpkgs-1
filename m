From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: add setuptools
Date: Wed, 10 Jul 2024 13:38:27 +0000
Message-ID: <325909.rc1672287556@nixpkgs.nixlore.dev>
In-Reply-To: <325909.patch.af59eb84ca37@nixpkgs.nixlore.dev>
References: <325909@nixpkgs.nixlore.dev> <325909.patch.af59eb84ca37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325909#discussion_r1672287556
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
> @@ -86,7 +86,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      cmake
>      ninja
>      git
> -    python3Packages.python
> +    (python3Packages.python.withPackages (p: [ p.setuptools ]))

What bothers me a bit is that recommonmark used a bit down below is not included in this environment. But if it works, I guess it is OK.
