From: "andre-brandao" <andre-brandao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 26 Feb 2025 13:06:49 +0000
Message-ID: <327982.c2684907720@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2684907720
X-GitHub-Login: andre-brandao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for those who just want to have a zen browser running while this is all being figured out. I've made a simple nix module that will just download an AppImage and add a desktop file.
> 

> You will need to download the logo on your own.


You dont need to download the logo, it comes with the app image which we can pkg as a nixpkg using appimageTools.wrapType2


packages/zen.nix
```nix
{ appimageTools, fetchurl, ... }:
let
  pname = "zen";
  version = "latest";

  src = fetchurl {
    url = "https://github.com/zen-browser/desktop/releases/latest/download/zen-x86_64.AppImage";
    sha256 = "sha256-1s5T9adpo55cLk+ECaiYtZCEQtuAkmr7/4IuxRfsL4U=";
  };

  appimageContents = appimageTools.extract {
    inherit pname version src;
  };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    # Install .desktop file
    install -m 444 -D ${appimageContents}/zen.desktop $out/share/applications/${pname}.desktop
    # Install icon
    install -m 444 -D ${appimageContents}/zen.png $out/share/icons/hicolor/128x128/apps/${pname}.png
  '';

  meta = {
    platforms = [ "x86_64-linux" ];
  };
}

```


in your nix config

```nix
  environment.systemPackages = with pkgs; [
    vim
   (callPackage ../../packages/zen.nix {})

  ];
```

edit: fix bellow
