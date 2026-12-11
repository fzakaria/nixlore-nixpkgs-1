From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktopToDarwinBundle: use magick instead of magick convert
Date: Fri, 11 Dec 2026 13:10:04 +0000
Message-ID: <596951.rc4888137472@nixpkgs.nixlore.dev>
In-Reply-To: <596951.rc4888027426@nixpkgs.nixlore.dev>
References: <596951@nixpkgs.nixlore.dev> <596951.rc4888027426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596951#discussion_r4888137472
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211131004.2ap9lB5hs1C4NLzbqgS1-A1IoA_TnE2lTshhbwpkTRc@z>

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -91,7 +91,7 @@ convertIconTheme() {
>          local dim=$((iconSize * scale))
>  
>          echo "desktopToDarwinBundle: resizing icon $in to $out, size $dim" >&2
> -        magick convert -scale "${dim}x${dim}" -density "$density" -units PixelsPerInch "$in" "$out"
> +        magick -scale "${dim}x${dim}" -density "$density" -units PixelsPerInch "$in" "$out"

> Should the input be moved in front for all other `magick` commands too?

Since you're touching those other lines already, I'd honestly just move the input in all of them to the front. For consistency, and "*some* commands care about input being at the front, the old version was more lenient" seems annoying to stumble into later… Not required though.
