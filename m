From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda-git: remove incompatible patches, bump git
Date: Mon, 29 Jul 2024 13:19:51 +0000
Message-ID: <330693.rc1695224026@nixpkgs.nixlore.dev>
In-Reply-To: <330693.patch.83851c6b2444@nixpkgs.nixlore.dev>
References: <330693@nixpkgs.nixlore.dev> <330693.patch.83851c6b2444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330693#discussion_r1695224026
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
> @@ -22,24 +22,6 @@ let
>        inherit rev sha256;
>      };
>  
> -    patches = [
> -      # Unconditionally look for translation files in $out/share/locale
> -      ./locale-path.patch

Not sure this one is safe to remove. If the Nixpkgs Darwin+tiles build still puts translation files in `share/locale` (by running `make install` during install phase), then we'll need that patch for the resulting binary to pick the translation files up.
