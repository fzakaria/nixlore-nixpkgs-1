From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: haiku-icon-theme
Date: Tue, 24 Dec 2024 08:10:51 +0000
Message-ID: <367777.c2560812979@nixpkgs.nixlore.dev>
In-Reply-To: <367777@nixpkgs.nixlore.dev>
References: <367777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367777#issuecomment-2560812979
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using another [one](https://github.com/tallero/haiku-icon-theme) (the one also used by the AUR). I've packaged on my own repository like this:
```nix
{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  gtk3,
  adwaita-icon-theme,
  breeze-icons,
  hicolor-icon-theme,
}:
let
  pname = "haiku-icon-theme";
  version = "0-unstable-2024-12-24";
in
stdenvNoCC.mkDerivation {
  inherit pname version;

  src = fetchFromGitHub {
    owner = "tallero";
    repo = "haiku-icon-theme";
    rev = "7577be42c717faace2c5a4db5cc92850d76df42b";
    hash = "sha256-3CRz0zRwDtZF1MgPG1+xyiimxG4RLZshW92hjk+TjRA=";
  };

  nativeBuildInputs = [
    gtk3
  ];

  propagatedBuildInputs = [
    adwaita-icon-theme
    breeze-icons
    hicolor-icon-theme
  ];

  dontDropIconThemeCache = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/icons
    cp -a Haiku $out/share/icons/

    for theme in $out/share/icons/*; do
      gtk-update-icon-cache -f $theme
    done

    runHook postInstall
  '';

  meta = {
    description = "Haiku icon theme";
    homepage = "https://github.com/tallero/haiku-icon-theme";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    maintainers = [ lib.maintainers.luftmensch-luftmensch ];
  };
}
```

I could make a PR later if you want
