From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktopToDarwinBundle: use magick instead of magick convert
Date: Fri, 11 Dec 2026 13:25:57 +0000
Message-ID: <596951.rc4888309275@nixpkgs.nixlore.dev>
In-Reply-To: <596951.rc4888027426@nixpkgs.nixlore.dev>
References: <596951@nixpkgs.nixlore.dev> <596951.rc4888027426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596951#discussion_r4888309275
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -91,7 +91,7 @@ convertIconTheme() {
>          local dim=$((iconSize * scale))
>  
>          echo "desktopToDarwinBundle: resizing icon $in to $out, size $dim" >&2
> -        magick convert -scale "${dim}x${dim}" -density "$density" -units PixelsPerInch "$in" "$out"
> +        magick -scale "${dim}x${dim}" -density "$density" -units PixelsPerInch "$in" "$out"

Agreed it's the clearer form, and fine to do for consistency. In practice it doesn't change the output for this hook. I just tested the latest push with the same packages and it works exactly like master now, without the deprecation warning.
