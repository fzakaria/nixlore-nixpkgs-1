From: "BlueDrink9" <BlueDrink9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: plasma6-applets-window-title
Date: Wed, 23 Apr 2025 03:19:44 +0000
Message-ID: <389976.c2822957235@nixpkgs.nixlore.dev>
In-Reply-To: <389976@nixpkgs.nixlore.dev>
References: <389976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389976#issuecomment-2822957235
X-GitHub-Login: BlueDrink9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get this working for myself using this .nix

```nix
{ pkgs, lib, ... }:

pkgs.stdenv.mkDerivation rec {
  pname = "plasma6-applets-window-title";
  version = "0.9.0";
  # This is an old one, but it may have a feature that truncates the title if its too big?
  # https://github.com/psifidotos/applet-window-title
  src = pkgs.fetchurl {
    url =
      "https://github.com/dhruv8sh/plasma6-window-title-applet/archive/refs/tags/v${version}.tar.gz";
    sha256 = "82a0ae9d10c47e36c510a45fb8f793891def81addfa32b0697b580a84d18a6c2";
  };

  nativeBuildInputs = [ pkgs.qt6.wrapQtAppsHook ];
  buildInputs = [ pkgs.kdePackages.breeze pkgs.kdePackages.plasma-workspace ];


  installPhase = ''
     mkdir -p $out/share/plasma/plasmoids/org.kde.windowtitle
     cp -r * $out/share/plasma/plasmoids/org.kde.windowtitle
     '';

  meta = with lib; {
    description = "Plasma 6 applet that shows the application title and icon for activ
 window";
    homepage = "https://github.com/dhruv8sh/plasma6-window-title-applet";
    license = licenses.gpl3;
  };
}
```

I imported the above into my pkgs list like
```
  home.packages = with pkgs; [
    (import ./plasma6-applets-window-title.nix { inherit pkgs lib; };)
```
