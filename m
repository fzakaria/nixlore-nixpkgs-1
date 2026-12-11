From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktopToDarwinBundle: use magick instead of magick convert
Date: Fri, 11 Dec 2026 13:10:03 +0000
Message-ID: <596951.rc4888137291@nixpkgs.nixlore.dev>
In-Reply-To: <596951.rc4888027426@nixpkgs.nixlore.dev>
References: <596951@nixpkgs.nixlore.dev> <596951.rc4888027426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596951#discussion_r4888137291
X-GitHub-Login: UlyssesZh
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

By the way should `-units` really be after `-density` though? Changing the resolution unit can convert an existing density value. I think this also needs fixing.
