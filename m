From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: 2.6.3 -> 2.7.4
Date: Mon, 09 Jun 2025 16:05:59 +0000
Message-ID: <412512.rc2136005564@nixpkgs.nixlore.dev>
In-Reply-To: <412512.rc2135879974@nixpkgs.nixlore.dev>
References: <412512@nixpkgs.nixlore.dev> <412512.rc2135879974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412512#discussion_r2136005564
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
> @@ -49,20 +51,33 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    "DESTPREFIX=${placeholder "out"}"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make $makeFlags install
> +    runHook postInstall
> +  '';

That's fine but why is your version 2.7.1?
