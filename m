From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: 0.7.7 -> 0.8.6
Date: Tue, 16 Jan 2024 23:01:42 +0000
Message-ID: <276860.rc1454177324@nixpkgs.nixlore.dev>
In-Reply-To: <276860.rc1454142246@nixpkgs.nixlore.dev>
References: <276860@nixpkgs.nixlore.dev> <276860.rc1454142246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276860#discussion_r1454177324
X-GitHub-Login: geri1701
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

I think this: https://github.com/NixOS/nixpkgs/issues/276729
