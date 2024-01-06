From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtas: init at 1.4.5
Date: Sat, 06 Jan 2024 02:41:14 +0000
Message-ID: <278372.rc1443568898@nixpkgs.nixlore.dev>
In-Reply-To: <278372.patch.a2c743f4fea9@nixpkgs.nixlore.dev>
References: <278372@nixpkgs.nixlore.dev> <278372.patch.a2c743f4fea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278372#discussion_r1443568898
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    homepage = "https://clementgallet.github.io/libTAS/";
> +    description = "GNU/Linux software to give TAS tools to games";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with maintainers; [ skyrina ];
> +    mainProgram = "libTAS";
> +    platforms = [ "i686-linux" "x86_64-linux" ];
> +  };
> +}

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "libtas";
  version = "1.4.5";

  src = fetchFromGitHub {
    owner = "clementgallet";
    repo = "libTAS";
    rev = "v${finalAttrs}";
    hash = "sha256-n4iaJG9k+/TFfGMDCYL83Z6paxpm/gY3thP9T84GeQU=";
  };

  nativeBuildInputs = [ autoreconfHook qt5.wrapQtAppsHook pkg-config ];
  buildInputs = [ SDL2 alsa-lib ffmpeg lua5_3 qt5.qtbase ];

  configureFlags = [
    "--enable-release-build"
  ];

  postInstall = ''
    mkdir -p $out/lib
    mv $out/bin/libtas*.so $out/lib/
  '';

  enableParallelBuilding = true;

  postFixup = ''
    wrapProgram $out/bin/libTAS \
      --suffix PATH : ${lib.makeBinPath [ file ]} \
      --set-default LIBTAS_SO_PATH $out/lib/libtas.so
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "libTAS";
      desktopName = "libTAS";
      exec = "${finalAttrs.meta.mainProgram} %U";
      icon = "libTAS";
      startupWMClass = "libTAS";
      keywords = [ "libTAS" ];
    })
  ];

  meta = with lib; {
    homepage = "https://clementgallet.github.io/libTAS/";
    description = "GNU/Linux software to give TAS tools to games";
    license = lib.licenses.gpl3Only;
    maintainers = with maintainers; [ skyrina ];
    mainProgram = "libTAS";
    platforms = [ "i686-linux" "x86_64-linux" ];
  };
})
```
you can use vars inside something like the suggestion above which saves on having to update multiple values, also should make nix-update usable for automatic package updates.
