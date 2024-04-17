From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfpc: allow compiling with markdown3
Date: Wed, 17 Apr 2024 20:21:11 +0000
Message-ID: <304885.rc1569484325@nixpkgs.nixlore.dev>
In-Reply-To: <304885.patch.27865166ef3e@nixpkgs.nixlore.dev>
References: <304885@nixpkgs.nixlore.dev> <304885.patch.27865166ef3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304885#discussion_r1569484325
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfpc/default.nix b/pkgs/applications/misc/pdfpc/default.nix
> @@ -41,6 +41,12 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://github.com/pdfpc/pdfpc/pull/716
> +    (fetchpatch {
> +      url = "https://github.com/pdfpc/pdfpc/commit/08e66b9d432e9598c1ee9a78b2355728036ae1a1.patch";
> +      hash = "sha256-SKH2GQ5/6Is36xOFmSs89Yw/w7Fnma3FrNqwjOlUQKM=";
> +    })
>    ];
>  
>    cmakeFlags = lib.optional stdenv.isDarwin "-DMOVIES=OFF";

```suggestion
  cmakeFlags = lib.optional stdenv.isDarwin (lib.cmakeBool "MOVIES" false);
```
