From: "duxovni" <duxovni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: standardnotes 3.181.23 is just a blank window with almost all of the UI missing
Date: Thu, 25 Jan 2024 19:40:58 +0000
Message-ID: <278191.c1910865477@nixpkgs.nixlore.dev>
In-Reply-To: <278191@nixpkgs.nixlore.dev>
References: <278191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278191#issuecomment-1910865477
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, here's the overlay I've been using:

```nix
final: prev: {
  standardnotes = let
    pname = "standardnotes";
    version = "3.183.22";
    src = prev.fetchurl {
      url = "https://github.com/standardnotes/app/releases/download/%40standardnotes%2Fdesktop%403.183.22/standard-notes-3.183.22-linux-x86_64.AppImage";
      hash = "sha256-tPbTgM13+c+wyhCAPawr3U71ofIHFN96x8QYes7RhfE=";
    };
    appimageContents = prev.appimageTools.extract { inherit pname version src; };
  in prev.appimageTools.wrapType2 {
    inherit pname version src;

    extraPkgs = pkgs: [ pkgs.libsecret ];

    extraInstallCommands = ''
      chmod -R +w $out
      mv $out/bin/${pname}-${version} $out/bin/${pname}

      ${prev.desktop-file-utils}/bin/desktop-file-install --dir $out/share/applications \
        --set-key Exec --set-value ${pname} ${appimageContents}/standard-notes.desktop
      ln -s ${appimageContents}/usr/share/icons $out/share
    '';
  };
}
```
