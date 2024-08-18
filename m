From: "CrepeGoat" <CrepeGoat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spade: enable build on darwin
Date: Sun, 18 Aug 2024 06:40:37 +0000
Message-ID: <335520.rc1720905400@nixpkgs.nixlore.dev>
In-Reply-To: <335520.patch.6fefc948ff57@nixpkgs.nixlore.dev>
References: <335520@nixpkgs.nixlore.dev> <335520.patch.6fefc948ff57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335520#discussion_r1720905400
X-GitHub-Login: CrepeGoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
> @@ -39,14 +41,19 @@ rustPlatform.buildRustPackage rec {
>      '')
>    ];
>  
> +  env.NIX_CFLAGS_LINK = lib.optionals stdenv.isDarwin "-L${python312}/lib/python3.12/config-3.12-darwin -lpython3.12";

I think this also needs the buildInputs include:
```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ python312 ];
  env.NIX_CFLAGS_LINK = lib.optionals stdenv.isDarwin "-L${python312}/lib/python3.12/config-3.12-darwin -lpython3.12";
```

(for some reason editing this branch locally and re-pushing is either freezing or failing, so I'll make the edits here.)
