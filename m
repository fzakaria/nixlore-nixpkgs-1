From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Sat, 08 Feb 2025 13:10:54 +0000
Message-ID: <376386.rc1947787165@nixpkgs.nixlore.dev>
In-Reply-To: <376386.rc1947743035@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev> <376386.rc1947743035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1947787165
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix b/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    hash = "sha256-SzGbsHy3Pwpr92512y/R3JLtC01jAveFavRGOYyr81U=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace nupd/executables.py \
> +      --replace-fail '"nurl"' '"${lib.getExe nurl}"' \
> +      --replace-fail '"nix-prefetch-url"' '"${nix}/bin/nix-prefetch-url"' \
> +      --replace-fail '"nix-prefetch-git"' '"${nix-prefetch-git}/bin/nix-prefetch-git"'

`lib.getExe' nix-prefetch-git "nix-prefetch-git"` then.
Same for `nix-prefetch-git`.
