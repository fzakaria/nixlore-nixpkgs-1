From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.systemd-manager outdated and crashes in Gnome 45.2 Wayland
Date: Mon, 05 Feb 2024 20:18:27 +0000
Message-ID: <279638.c1928026159@nixpkgs.nixlore.dev>
In-Reply-To: <279638@nixpkgs.nixlore.dev>
References: <279638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279638#issuecomment-1928026159
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib, stdenv, fetchzip, buildPackages }:

stdenv.mkDerivation rec {
  pname = "systemd-manager";
  version = "15";

  src = fetchzip {
    url = "https://github.com/hardpixel/systemd-manager/releases/download/v${version}/systemd-manager-v${version}.zip";
    hash = "sha256-IIiHvntAnaEJIiofNDOQXDKeJupyEMys32N8Qz1IfXk=";
    stripRoot = false;
  };

  passthru = {
    extensionUuid = "systemd-manager@hardpixel.eu";
    extensionPortalSlug = "systemd-manager";
  };

  nativeBuildInputs = [ buildPackages.glib ];

  buildPhase = ''
    runHook preBuild
    if [ -d schemas ]; then
      glib-compile-schemas --strict schemas
    fi
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/gnome-shell/extensions
     cp -r -T . $out/share/gnome-shell/extensions/${passthru.extensionUuid}
    runHook postInstall
  '';

  meta = with lib; {
    description = "GNOME Shell extension to manage systemd services";
    license = licenses.gpl2Plus;
    maintainers = with maintainers; [ ];
    homepage = "https://github.com/hardpixel/systemd-manager";
  };
}
```
This works as a standalone package, for inclusion in `nixpkgs` you'd probably be fine not declaring `nativeBuildInputs`,`buildPhase`,`meta.license`. Would be happy to make a PR for it, though it's not something I'd actively mantain/use myself.

Just updating the metadata itself wont do, as it would still be pulling from `https://extensions.gnome.org/` for nonexistent files.
