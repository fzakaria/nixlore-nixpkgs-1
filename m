From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: 0.7.7 -> 0.8.6
Date: Tue, 16 Jan 2024 23:33:42 +0000
Message-ID: <276860.rc1454202778@nixpkgs.nixlore.dev>
In-Reply-To: <276860.rc1454142246@nixpkgs.nixlore.dev>
References: <276860@nixpkgs.nixlore.dev> <276860.rc1454142246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276860#discussion_r1454202778
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
> @@ -69,10 +67,8 @@ rustPlatform.buildRustPackage rec {
>    postInstall = ''
>      install -Dm444 $src/res/oculante.png -t $out/share/icons/hicolor/128x128/apps/
>      install -Dm444 $src/res/oculante.desktop -t $out/share/applications
> -  '';
> -
> -  postFixup = lib.optionalString stdenv.isLinux ''
> -    patchelf $out/bin/oculante --add-rpath ${lib.makeLibraryPath [ libxkbcommon libX11 ]}
> +    wrapProgram $out/bin/oculante \

I doubt it ever worked honestly, if it did then by luck of having some env vars set up properly via desktop environment. Even on 2e59fd5ffc1a15f5a71d1593a8969f9608edca0b I get libgl errors on startup
