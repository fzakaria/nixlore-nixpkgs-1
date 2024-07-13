From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poptracker: add XDG desktop file and format with nixfmt-rfc-style
Date: Sat, 13 Jul 2024 04:25:27 +0000
Message-ID: <326697.rc1676752867@nixpkgs.nixlore.dev>
In-Reply-To: <326697.rc1676696921@nixpkgs.nixlore.dev>
References: <326697@nixpkgs.nixlore.dev> <326697.rc1676696921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326697#discussion_r1676752867
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -53,10 +57,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (makeDesktopItem {
> +      name = "poptracker";
> +      desktopName = "PopTracker";
> +      exec = "poptracker";
> +      comment = "Universal, scriptable randomizer tracking solution";
> +      categories = [
> +        "Game"
> +        "Utility"

If it's installed into the correct dir (`$out/share/pixmaps/` or `$out/share/icons/hicolor/<size>/apps/`), simply the name of the icon should suffice. Absolute paths are possible but discouraged for desktop files (see #308324)
