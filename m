From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Fri, 03 Jan 2025 09:36:03 +0000
Message-ID: <343456.c2568942308@nixpkgs.nixlore.dev>
In-Reply-To: <343456@nixpkgs.nixlore.dev>
References: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456#issuecomment-2568942308
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waiting for the upstream fix to come, I temporary added to my system configuration the wrapped AppImage, which is working fine:

```nix
{ appimageTools, fetchurl }:
let
  pname = "musescore-appimage";
  version = "4.4.4";
  src = fetchurl {
    url = "https://cdn.jsdelivr.net/musescore/v${version}/MuseScore-Studio-${version}.243461245-x86_64.AppImage";
    hash = "sha256-g5mb9mPqh5lDV2wIBugzFMKtjJzGuXm5mIZVvsyRBh4=";
  };
  appimageContents = appimageTools.extractType2 { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 ${appimageContents}/share/applications/org.musescore.MuseScore4portable.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/org.musescore.MuseScore4portable.desktop \
      --replace-fail 'Exec=mscore4portable %U' 'Exec=${pname}'
    cp -r ${appimageContents}/share/icons $out/share
  '';
}
```
