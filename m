From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: init at 3.4.1
Date: Tue, 23 Jan 2024 05:38:55 +0000
Message-ID: <282975.c1905326307@nixpkgs.nixlore.dev>
In-Reply-To: <282975@nixpkgs.nixlore.dev>
References: <282975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282975#issuecomment-1905326307
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some amendments so that the darwin and linux derivations are in a single file:
```nix
{ stdenv, fetchurl, lib, makeDesktopItem, makeWrapper, undmg, autoPatchelfHook
, dpkg, wrapGAppsHook

, libappindicator, libnotify, libsecret, mpv-unwrapped, xdg-user-dirs }:
let
  pname = "spotube";
  version = "3.4.0";
  appname = "Spotube";
  meta = with lib; {
    description = ''
      An open source, cross-platform Spotify client compatible across multiple platforms
              utilizing Spotify's data API and YouTube (or Piped.video or JioSaavn) as an audio source,
              eliminating the need for Spotify Premium'';
    homepage = "https://spotube.netlify.app/";
    downloadPage = "https://github.com/KRTirtho/spotube/releases";
    license = licenses.bsdOriginal;
    maintainers = with lib.maintainers; [ tomasajt ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };

  filename = if stdenv.isDarwin then
    "${appname}-macos-universal.dmg"
  else
    "${appname}-linux-x86_64.deb";

  src = fetchurl {
    url =
      "https://github.com/KRTirtho/spotube/releases/download/v${version}/${filename}";
    hash = if stdenv.isDarwin then
      "sha256-dif2ec37QL9FVPGgqqvtB2zRX6P3NCth5FFnpASR/As="
    else
      "sha256-XBciTNWsmaY1C8ji+SCWWP/M/uIDZHM9fi9wucHJsBY=";
  };

  icon = fetchurl {
    url =
      "https://raw.githubusercontent.com/KRTirtho/spotube/nightly/assets/spotube-logo.png";
    hash = "sha256-gyzP3ynzuZFN0osmEAjwGfYmbfVxE9Nm2fLJ8q8G6BE=";
  };

  desktopItem = makeDesktopItem {
    name = "${pname}";
    desktopName = "${appname}";
    comment = "An open source spotify client.";
    icon = "${pname}";
    exec = "feishin %U";
    categories = [ "Audio" ];
    mimeTypes = [ "x-scheme-handler/${pname}" ];
  };

  darwin = stdenv.mkDerivation {
    inherit pname version src appname;

    meta = meta // { platforms = [ "x86_64-darwin" "aarch64-darwin" ]; };

    sourceRoot = "${appname}.app";
    nativeBuildInputs = [ makeWrapper undmg ];
    installPhase = ''
      runHook preInstall
      mkdir -p $out/{Applications/${appname}.app,bin}
      cp -R . $out/Applications/${appname}.app
      makeWrapper $out/Applications/${appname}.app/Contents/MacOS/${appname} $out/bin/${pname}
      runHook postInstall
    '';
  };

  linux = stdenv.mkDerivation {
    inherit pname version src appname;

    meta = meta // { platforms = [ "x86_64-linux" ]; };

    nativeBuildInputs = [ autoPatchelfHook dpkg makeWrapper wrapGAppsHook ];

    buildInputs = [ libappindicator libnotify libsecret mpv-unwrapped ];

    dontWrapGApps = true;

    installPhase = ''
      runHook preInstall
      mkdir -p $out
      mv usr/* $out
      runHook postInstall
    '';

    preFixup = ''
      patchelf $out/share/spotube/lib/libmedia_kit_native_event_loop.so \
          --replace-needed libmpv.so.1 libmpv.so.2
    '';

    postFixup = ''
      makeWrapper $out/share/spotube/spotube $out/bin/spotube \
          "''${gappsWrapperArgs[@]}" \
          --prefix LD_LIBRARY_PATH : $out/share/spotube/lib:${
            lib.makeLibraryPath [ mpv-unwrapped ]
          } \
          --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
    '';
  };

in if stdenv.isDarwin then darwin else linux

```
I'm not on my linux boxen atm so I'm assuming your above derivation builds correctly and just modularised it. Appreciate the effort you put in <3

N.B the desktopItem is redundant, but left it in there just in case the linux derivation doesn't make one in current state.
