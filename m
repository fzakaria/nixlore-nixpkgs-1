From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Mon, 26 Aug 2024 17:47:26 +0000
Message-ID: <337116.rc1731597348@nixpkgs.nixlore.dev>
In-Reply-To: <337116.rc1730256103@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.rc1730256103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1731597348
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    })
> +  ];
> +  meta = {
> +    description = "A breathtaking 3D space game in the rings of Jupiter";
> +    homepage = "https://yunicode.itch.io/outgly";
> +    downloadPage = "https://codeberg.org/outfly/outfly/releases";
> +    changelog = "https://codeberg.org/outfly/outfly/releases/tag/v${version}";
> +    license = lib.licenses.gpl3;

@zimward thank you for the quick review!

have been thinking about this and im not sure what the correct approach is here.

The assumption here was that the entire game and its source could be treated as GPL-3. All assets appear to be under licenses that should allow for adaptations/derivative work to be licensed in a GPL-3 compatible manner.

If the game and its source can not be be considered a single work for this purpose, or this violates the intent of the meta.license attribute im not sure what to do about the Pixabay license.
It would require a custom license and it seems to have a number of restrictions on unmodified works, including forbidding selling it, making the package at probably at least unfree.
But im happy to add licenses for the assets if that is the correct way

Unsurprisingly im not a lawyer and my knowledge of copyright and how nixpkgs approaches licenses is limited.
If you can point at any guidance on how to use licenses in nixpkgs that would be appreciated.
