From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: remove version number from name
Date: Wed, 02 Oct 2024 17:39:56 +0000
Message-ID: <345754.rc1784956829@nixpkgs.nixlore.dev>
In-Reply-To: <345754.rc1784934910@nixpkgs.nixlore.dev>
References: <345754@nixpkgs.nixlore.dev> <345754.rc1784934910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345754#discussion_r1784956829
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/update.sh b/pkgs/by-name/pl/plex-desktop/update.sh
> @@ -73,6 +73,7 @@ sed --regexp-extended \
>  # try to build the updated version
>  #
>  
> +export NIXPKGS_ALLOW_UNFREE=1

With `export` specifically or allowing unfree packages this way in general? `env NIXPKGS_ALLOW_UNFREE=1 nix-build -A plex-desktop` probably isn't an improvement.

If we want to allowUnfree a different way, I'll have to look into that. I'm not sure what the straightforward answer is other than using the environment variable and using `nix-build` or `nix build --impure` in a shell script.
