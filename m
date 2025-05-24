From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 24 May 2025 09:04:43 +0000
Message-ID: <404045.rc2105765146@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.a6826b410364@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.a6826b410364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2105765146
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14906,6 +14906,8 @@ with pkgs;
>    amoeba-data = callPackage ../games/amoeba/data.nix { };
>  
>    anki = callPackage ../games/anki { };
> +  anki-utils = callPackage ../games/anki/addons/anki-utils.nix { };
> +  anki-addons = recurseIntoAttrs (callPackage ../games/anki/addons { });

This can be renamed to a camel-case `ankiAddons` for more consistency with scopes of similar nature (`python3Packages`, `nodePackages`, `OCamlPackages`, ...). But on the other hand it's also consistent with the other `anki-*` attributes, so this could be fine, too.
