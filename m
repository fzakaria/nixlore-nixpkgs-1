From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdarr-server: init at 2.25.01
Date: Wed, 05 Mar 2025 08:15:11 +0000
Message-ID: <344525.c2700176559@nixpkgs.nixlore.dev>
In-Reply-To: <344525@nixpkgs.nixlore.dev>
References: <344525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344525#issuecomment-2700176559
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I started with nix and my first server is tdarr.

However I'm not very familiar with the build from own assets using nix. But I noticed that this config is not complete.
Here is my try (I couldn't get it working. `fetchurl` is always undefined and all my tries to fix this didn't help):

```
{ stdenv,
  lib,
  makeBinaryWrapper,
  fetchurl,
  unzip,
  jellyfin-ffmpeg,
  mkvtoolnix-cli,
  tesseract,
  handbrake,
  ccextractor,
  apprise,
}:

stdenv.mkDerivation rec {
  pname = "tdarr-server";
  version = "2.35.02";
  src = fetchurl {
    # Urls can be found here https://storage.tdarr.io/versions.json
    url = "https://storage.tdarr.io/versions/${version}/linux_x64/Tdarr_Server.zip";
    sha256 = "sha256-jIPPss22aCFydWcBE30IXBc6zDsOzc27nm4StOd4VCE=";
  };

  buildInputs = [
    tesseract
  ];

  nativeBuildInputs = [
    unzip
    makeBinaryWrapper
  ];

  unpackPhase = ''
    unzip $src
  '';

  dontConfigure = true;
  dontBuild = true;

  patchPhase = ''
    # Remove bundled ffmpeg and ccextractor, since we will be using the one from nixpkgs
    rm -rf ./assets/app/ffmpeg
    rm -rf ./assets/app/ccextractor
  '';

  installPhase =
    let
      binName = "Tdarr_Server";
      trayBinName = "Tdarr_Server_Tray";
    in
    ''
      mkdir -p $out
      cp -r ./ $out
      mkdir $out/bin
      ln -s $out/${binName} $out/bin/${binName}
      ln -s $out/${trayBinName} $out/bin/${trayBinName}
      makeBinaryWrapper $out/${binName} $out/bin/${binName} \
        --set ffmpegPath ${jellyfin-ffmpeg}/bin/ffmpeg \
        --set handbrakePath ${handbrake}/bin/HandBrakeCLI \
        --set mkvpropeditPath ${mkvtoolnix-cli}/bin/mkvpropedit \
        --set ffprobePath ${jellyfin-ffmpeg}/bin/ffprobe \
        --set ccextractorPath ${ccextractor}/bin/ccextractor \
        --set apprisePath ${apprise}/bin/apprise \
        --set rootDataDir /opt/tdarr
    '';

  meta = with lib; {
    mainProgram = "Tdarr_Server";
    description = "Distributed transcode automation";
    homepage = "https://tdarr.io";
    license = licenses.unfree;
    platforms = [ "x86_64-linux" ];
    maintainers = with maintainers; [ ];
  };
}
```

Ideas:
1. Use fetchzip instead of fetchurl and unzip
2. I think we don't need `tesseract` since I added `ccextractor` (not 100% sure, but `ccextractor` should depend on it)
3. I prefer jellyfin-ffmpeg over ffmpeg
4. I don't know if the configuration `apprisePath` exists
5. `rootDataDir` is mainly set for testing on my machine
6. sha256 is outdated for my version
