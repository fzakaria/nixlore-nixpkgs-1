From: "elliott-farrall" <elliott-farrall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wljs-notebook
Date: Mon, 17 Mar 2025 12:27:01 +0000
Message-ID: <384937.c2729304514@nixpkgs.nixlore.dev>
In-Reply-To: <384937@nixpkgs.nixlore.dev>
References: <384937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384937#issuecomment-2729304514
X-GitHub-Login: elliott-farrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also be interested in seeing this added. I had a go at packaging it using `makeWrapper` to link in all the required libraries like so:
```nix
{
  lib,
  stdenv,
  fetchzip,
  makeWrapper,
  glib,
  ffmpeg,
  nss,
  nspr,
  dbus,
  atk,
  cups,
  libdrm,
  gtk3,
  pango,
  cairo,
  xorg,
  libgbm,
  expat,
  libxkbcommon,
  alsa-lib,
  libuv,
  libGL
}:

stdenv.mkDerivation rec {
  pname = "wolfram-js-frontend";
  version = "2.7.0";

  src = fetchzip {
    url = "https://github.com/JerryI/wolfram-js-frontend/releases/download/v${version}/wljs-notebook-${version}-x64-gnulinux.zip";
    hash = "sha256-dvJ9P4+Ym7seAS0gn+BINlsL4+OsWqOSWTyYSDoHAxs=";
    stripRoot = false;
  };

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall

    makeWrapper $src/wljs-notebook $out/bin/wolfram-js-frontend \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ glib ffmpeg nss nspr dbus atk cups libdrm gtk3 pango cairo xorg.libX11 xorg.libXcomposite xorg.libXdamage xorg.libXext xorg.libXfixes xorg.libXrandr libgbm expat xorg.libxcb libxkbcommon alsa-lib libuv libGL ]}"

    runHook postInstall
  '';

  meta = {
    description = "Freeware notebook environment for Wolfram Language written in Javascript";
    homepage = "https://github.com/JerryI/wolfram-js-frontend";
    license = lib.licenses.gpl3Only;
    # maintainers = with lib.maintainers; [ ];
    mainProgram = "wolfram-js-frontend";
    platforms = lib.platforms.all;
  };
}
```
Not sure if this is the best way of doing it but just wanted to see if it would run. The installer does start but crashes when trying to load `run_uvloop` from `~/.config/wljs-notebook/wl_packages/KirillBelov_CSockets/LibraryResources/Linux-x86-64-v<version>/usockets.so`. It tries version 7, 6  (failing to load on both) and then 5 (failing since it does not exist).

I think this has something to with `libuv` but I have already linked this in the wrapper so not sure where to go from here.
