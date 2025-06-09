From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: 2.6.3 -> 2.7.4
Date: Mon, 09 Jun 2025 16:22:08 +0000
Message-ID: <412512.rc2136030484@nixpkgs.nixlore.dev>
In-Reply-To: <412512.rc2135879974@nixpkgs.nixlore.dev>
References: <412512@nixpkgs.nixlore.dev> <412512.rc2135879974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412512#discussion_r2136030484
X-GitHub-Login: mksafavi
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

> That's fine but why is your version 2.7.1?

The v2.7.1 is in a commit after the makefile changes. That's probably why I didn't notice the Makefile not being there.
Would you think it would be better to merge this pr with version 2.6.3 from the new codeberg repo plus the makefile changes? 
Then I can open a new pr for updating to 2.7.1 against the staging-next (for rust 1.87). There I can fix it to use the jestfile.
