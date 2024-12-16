From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] epsonscan2: 6.7.63.0 -> 6.7.70.0
Date: Mon, 16 Dec 2024 20:39:20 +0000
Message-ID: <365687.rc1887559806@nixpkgs.nixlore.dev>
In-Reply-To: <365687.patch.2d56a18c3ee4@nixpkgs.nixlore.dev>
References: <365687@nixpkgs.nixlore.dev> <365687.patch.2d56a18c3ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365687#discussion_r1887559806
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epsonscan2/default.nix b/pkgs/misc/drivers/epsonscan2/default.nix
> @@ -55,26 +55,29 @@ stdenv.mkDerivation {
> [...]
> -      hash = "sha256-4ih3vZjPwWiiAxKfpLIwbbsk1K2oXSuxGbT5PVwfUsc=";
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/0003-Use-XDG-open-to-open-the-directory.patch?h=epsonscan2";
> +      hash = "sha256-H3lle1SXkkpbBkozYEwiX0z9oTUubTpB+l91utxH03M=";
>      })
>    ];
>  
>    postPatch = ''
> +    rm CMakeCache.txt

fyi that is needed as the currents version archive contains that cmake cache file, thus cmake is unhappy about our build system.
