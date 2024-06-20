From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poutine: add shell completions
Date: Thu, 20 Jun 2024 20:38:57 +0000
Message-ID: <321317.rc1648101689@nixpkgs.nixlore.dev>
In-Reply-To: <321317.patch.d0fe03881d2b@nixpkgs.nixlore.dev>
References: <321317@nixpkgs.nixlore.dev> <321317.patch.d0fe03881d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321317#discussion_r1648101689
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poutine/package.nix b/pkgs/by-name/po/poutine/package.nix
> @@ -15,13 +17,22 @@ buildGoModule rec {
>      hash = "sha256-T81Qi79VaZzfKL4niTZQW+gwwiBcyInALrvyUg1V4Ck=";
>    };
>  
> +  nativeBuildInputs = [ installShellFiles ];

`nativeBuildInputs` is out of phases order.

https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases

`vendorHash` is unpackPhase (it's a bundle of deps, agree?)
`ldflags` is configurePhase
`nativeBuildInputs` is buildPhase
