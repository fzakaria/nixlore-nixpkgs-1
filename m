From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Wed, 13 Dec 2023 21:37:27 +0000
Message-ID: <273641.c1854738623@nixpkgs.nixlore.dev>
In-Reply-To: <273641@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#issuecomment-1854738623
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay here's something that works with both versions:
```nix
{ lib
, stdenv
, fetchbzr
, substituteAll
, libsForQt5
, old ? false
}:

let
  versionTable = {
    old = {
      version = "0.4.15";
      release = "SR10";
      branch = "simulide_0.4.14"; # the branch name does not mach the version for some reason
      rev = "291";
      sha256 = "sha256-BBoZr/S2pif0Jft5wrem8y00dXl08jq3kFiIUtOr3LM=";
    };
    new = {
      version = "1.1.0";
      release = "RC0";
      branch = "1.1.0";
      rev = "1909";
      sha256 = "sha256-AvucduVraSlTXT8Hnpgh9i5Tsxji++vgjAJX1ZFnMs4=";
    };
  };
  versionInfo = if old then versionTable.old else versionTable.new;
in

stdenv.mkDerivation {
  pname = "simulide";
  version = "${versionInfo.version}-${versionInfo.release}";

  src = fetchbzr {
    url = "https://code.launchpad.net/~arcachofo/simulide/${versionInfo.branch}";
    inherit (versionInfo) rev sha256;
  };

  postPatch = ''
    sed -i resources/simulide.desktop \
      -e "s|^Exec=.*$|Exec=simulide|" \
      -e "s|^Icon=.*$|Icon=simulide|"
    sed -i SimulIDE.pro \
      -e "s|^VERSION = .*$|VERSION = ${versionInfo.version}|" \
      -e "s|^RELEASE = .*$|RELEASE = -${versionInfo.release}|" \
      -e "s|^REV_NO = .*$|REV_NO = ${versionInfo.rev}|" \
      -e "s|^BUILD_DATE = .*$|BUILD_DATE = ??-??-??|"
  '';

  preConfigure = ''
    cd build_XX
  '';

  nativeBuildInputs = [
    libsForQt5.qmake
    libsForQt5.wrapQtAppsHook
  ];

  buildInputs = [
    libsForQt5.qtserialport
    libsForQt5.qtmultimedia
    libsForQt5.qttools
  ] ++ lib.optional old libsForQt5.qtscript;

  installPhase = ''
    runHook preInstall

    install -Dm644 ../resources/simulide.desktop $out/share/applications/simulide.desktop
    install -Dm644 ../resources/icons/hicolor/256x256/simulide.png $out/share/icons/hicolor/256x256/apps/simulide.png

    mkdir -p $out/share/simulide $out/bin

    pushd executables/SimulIDE_*
    ${lib.optionalString old ''
      cp -r share/simulide/* $out/share/simulide
      cp bin/simulide $out/bin/simulide
    ''}
    ${lib.optionalString (!old) ''
      cp -r * $out/share/simulide
      mv $out/share/simulide/simulide $out/bin/simulide
    ''}
    popd

    runHook postInstall
  '';

  meta = {
    description = "A simple real time electronic circuit simulator";
    longDescription = ''
      SimulIDE is a simple real time electronic circuit simulator, intended for hobbyist or students
      to learn and experiment with analog and digital electronic circuits and microcontrollers.
      It supports PIC, AVR, Arduino and other MCUs and MPUs.
    '';
    homepage = "https://simulide.com/";
    license = lib.licenses.gpl3Only;
    mainProgram = "simulide";
    maintainers = with lib.maintainers; [ carloscraveiro tomasajt ];
    platforms = lib.platforms.unix;
  };
}
```
I don't know if there's a better way than this, if we want to stay in the `pkgs/by-name` structure. You'll need to override the `old` attribute to true for the older version.

We could do a thing other packages do: versioning in the package name. By this, I mean something like `simulide_0_4_15`, `simulide_1_0_0` and `simulide_1_1_0` are all in nixpkgs (`simulide` being an alias for the latest stable version), with a generic builder, like what I have done here. And all we'd need to do is update the `versionTable` when there's a new release (like `-SR1` to `-SR2`)

I think the priority is to get it to state that can be committed, and then do some restructuring in another PR.
