From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: add `arch64-darwin` support
Date: Mon, 04 Nov 2024 19:42:29 +0000
Message-ID: <352519.rc1828286499@nixpkgs.nixlore.dev>
In-Reply-To: <352519.patch.44fec1f60218@nixpkgs.nixlore.dev>
References: <352519@nixpkgs.nixlore.dev> <352519.patch.44fec1f60218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352519#discussion_r1828286499
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jameica/default.nix b/pkgs/applications/office/jameica/default.nix
> @@ -76,6 +77,13 @@ stdenv.mkDerivation rec {
>      install -Dm644 build/jameica-icon.png $out/share/pixmaps/jameica.png
>      cp ${desktopItem}/share/applications/* $out/share/applications/
>  
> +    # Create .app bundle for macOS

Can you end the multiline string after the cp ${desktopItem} line, and then concatenate a lib.optionalString with the darwin-specific bits? This seems more consistent with the rest of nixpkgs, especially when conditionally adding other multiline strings.
