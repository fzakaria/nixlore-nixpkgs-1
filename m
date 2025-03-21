From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Fri, 21 Mar 2025 16:02:27 +0000
Message-ID: <391836.rc2007884375@nixpkgs.nixlore.dev>
In-Reply-To: <391836.rc2007845114@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.rc2007845114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2007884375
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -48,62 +58,88 @@ stdenv.mkDerivation rec {
> [...]
> -      src/vlock/Makefile.am
> -  '';
> +  postPatch =
> +    ''
> +      # Renaming keymaps with name clashes, because loadkeys just picks
> +      # the first keymap it sees. The clashing names lead to e.g.
> +      # "loadkeys no" defaulting to a norwegian dvorak map instead of
> +      # the much more common qwerty one.

This section was moved, not added by the author, thus it shouldn't be changed here.
