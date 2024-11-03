From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slade, sladeUnstable: Fix and update
Date: Sun, 03 Nov 2024 02:48:18 +0000
Message-ID: <322061.rc1826891883@nixpkgs.nixlore.dev>
In-Reply-To: <322061.rc1826640741@nixpkgs.nixlore.dev>
References: <322061@nixpkgs.nixlore.dev> <322061.rc1826640741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322061#discussion_r1826891883
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -102,13 +104,17 @@ stdenv.mkDerivation rec {
> [...]
>      (if compat30 then "--enable-compat30" else "--disable-compat30")
>    ] ++ lib.optional unicode "--enable-unicode"
>    ++ lib.optional withMesa "--with-opengl"
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      "--with-osx_cocoa"
>      "--with-libiconv"
> +    "--with-urlsession" # for wxWebRequest
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

Fixed (squashed) in e5f14ba8f2927c639b0d4fad1094c416a098f784.
