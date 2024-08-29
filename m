From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: darwin-fix
Date: Thu, 29 Aug 2024 08:17:35 +0000
Message-ID: <338033.rc1735777253@nixpkgs.nixlore.dev>
In-Reply-To: <338033.patch.0c3d12a3e5d4@nixpkgs.nixlore.dev>
References: <338033@nixpkgs.nixlore.dev> <338033.patch.0c3d12a3e5d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338033#discussion_r1735777253
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -132,6 +131,11 @@ buildPythonApplication rec {
>      '';
>    in ''
>      runHook preBuild
> +
> +    # Add the font by hand because fontconfig does not finds it in darwin
> +    mkdir ./fonts/
> +    cp "${(nerdfonts.override {fonts = ["NerdFontsSymbolsOnly"];})}/share/fonts/truetype/NerdFonts/SymbolsNerdFontMono-Regular.ttf" ./fonts/

I'm using `kitty` from `nixpkgs-24.05-darwin` branch and I have not encountered any issues in this regard with the existing derivation.
How could I reproduce the issue being fixed here?
