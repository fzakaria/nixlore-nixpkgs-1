From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterglow-cursors-recolored: init at 0-unstable-2023-10-04
Date: Mon, 29 Jan 2024 19:48:46 +0000
Message-ID: <284617.rc1470121391@nixpkgs.nixlore.dev>
In-Reply-To: <284617.rc1470090080@nixpkgs.nixlore.dev>
References: <284617@nixpkgs.nixlore.dev> <284617.rc1470090080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284617#discussion_r1470121391
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  meta = with lib; {
> +    description = "Recolors of the original Afterglow Cursors";
> +    homepage = "https://github.com/TeddyBearKilla/Afterglow-Cursors-Recolored";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.all;
> +    license = licenses.gpl3Plus;
> +  };
> +}

I'm not entirely sure that would be realistically be that much less storage used though.

For the user to even build the package, they would first have to download the entire source of the package into the nix store. Afterwards, we'd copy parts of it into this derivation.

If we however installed everything at once, and the user downloaded it, they could just pull it from the build cache and have a single copy of all the themes.
