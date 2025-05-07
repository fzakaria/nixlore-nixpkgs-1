From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket-minimal: Fix on Darwin
Date: Wed, 07 May 2025 21:26:03 +0000
Message-ID: <405052.rc2078518695@nixpkgs.nixlore.dev>
In-Reply-To: <405052.patch.d59541c99eae@nixpkgs.nixlore.dev>
References: <405052@nixpkgs.nixlore.dev> <405052.patch.d59541c99eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405052#discussion_r2078518695
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
> @@ -49,8 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
>        circumvent this error.
>      */
>      ./patches/force-remove-codesign-then-add.patch
> +    ./patches/darwin-cs-preprocess.patch
>    ];
>  
> +  patchFlags = [ "-p2" ];

The `fetchpatch` function has `stripLen` parameter that can be used instead. That approach will also make editing the other patch unnecessary.
