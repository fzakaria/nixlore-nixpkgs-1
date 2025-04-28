From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmopolitan: 2.2 -> 4.0.2
Date: Mon, 28 Apr 2025 08:04:24 +0000
Message-ID: <400333.rc2063119052@nixpkgs.nixlore.dev>
In-Reply-To: <400333.patch.9251c4616cec@nixpkgs.nixlore.dev>
References: <400333@nixpkgs.nixlore.dev> <400333.patch.9251c4616cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400333#discussion_r2063119052
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmopolitan/package.nix b/pkgs/by-name/co/cosmopolitan/package.nix
> @@ -27,6 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  postPatch = ''
> +    sed -i '/^DOWNLOAD := $(shell build\/download-cosmocc.sh /d' Makefile
> +    mkdir .cosmocc
> +    ln -s ${cosmocc} .cosmocc/3.9.2

So this is using the downloaded binary cosmocc to bootstrap, right? Nothing against that just clarifying
