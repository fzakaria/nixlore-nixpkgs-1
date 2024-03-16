From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Sat, 16 Mar 2024 11:04:59 +0000
Message-ID: <296127.c2001950294@nixpkgs.nixlore.dev>
In-Reply-To: <296127@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#issuecomment-2001950294
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I did the same but wasn't finished to publish it yet because of testing:
```
{ stdenv
, lib
, fetchurl
, dpkg
, electron
, makeWrapper
}: let
  pname = "protonmail-desktop";
  binName = "proton-mail";

in stdenv.mkDerivation {
  inherit pname;
  version = "1.0.0-beta";

  src = fetchurl {
    url = "https://proton.me/download/mail/linux/ProtonMail-desktop-beta.deb";
    hash = "sha256-3FRm02Ew9GuGMXFAkwSL+FbeLyaI1SmpDU3A5eJh6TU=";
  };

  dontConfigure = true;
  dontBuild = true;

  nativeBuildInputs = [ makeWrapper dpkg ];

  unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp -r usr/share/ $out/
    cp -r usr/lib/proton-mail/resources/app.asar $out/share/

    makeWrapper ${electron}/bin/electron $out/bin/${binName} \
      --add-flags $out/share/app.asar \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
      --set-default ELECTRON_IS_DEV 0 \
      --inherit-argv0

    runHook postInstall
  '';

  meta = with lib; {
    description = "Proton Mail Desktop-App for Linux";
    homepage = "https://github.com/ProtonMail/inbox-desktop";
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
    mainProgram = binName;
    maintainers = with maintainers; [ sebtm ];
  };
}
```
This is what I ended up with, not problems so far but only used a few hours.
