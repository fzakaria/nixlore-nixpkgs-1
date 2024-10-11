From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: xp-pen-tablet
Date: Fri, 11 Oct 2024 16:12:39 +0000
Message-ID: <347116.c2407727576@nixpkgs.nixlore.dev>
In-Reply-To: <347116@nixpkgs.nixlore.dev>
References: <347116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347116#issuecomment-2407727576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I haven't tested this yet, but a very kind person on [reddit](https://www.reddit.com/r/NixOS/comments/1g0q72t/how_hard_is_it_to_package_something_for_nix/) gave me this. I hope that it can be used to assist you.

--------------------------------------------------------------------------------------------------------------
"Using the examples I've quickly thrown together a package that launches the UI at least. I can't test further since I don't have the hardware, so it may need additional wrappers like some of the other packages have.

```
{
  fetchzip,
  stdenvNoCC,
  autoPatchelfHook,
  makeWrapper,
  wrapQtAppsHook,
  libusb1,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "xp-pen-artist-pro-driver";
  version = "4.0.4-240815";

  src = fetchzip {
    # url = "https://www.xp-pen.com/download/file.html?id=3325&pid=990&ext=gz";
    url = "https://download01.xp-pen.com/file/2024/08/XPPenLinux${finalAttrs.version}.tar.gz";
    name = "xp-pen-artist-pro-driver";
    hash = "sha256-NVO9VaUmcQDI4rL76BBQDmII8vpmmo9qgcGetv6CIFE=";
  };

  postPatch = ''
    substituteInPlace App/etc/xdg/autostart/xppentablet.desktop App/usr/share/applications/xppentablet.desktop \
      --replace-fail "Exec=/usr/lib/pentablet/PenTablet.sh" "Exec=${placeholder "out"}/bin/PenTablet"

    substituteInPlace App/etc/xdg/autostart/xppentablet.desktop App/usr/share/applications/xppentablet.desktop \
      --replace-fail "Icon=/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "Icon=xppentablet"
  '';

  nativeBuildInputs = [
    autoPatchelfHook
    wrapQtAppsHook
    makeWrapper
  ];

  dontBuild = true;
  dontWrapQtApps = false;

  buildInputs = [
    libusb1
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{opt,bin}
    cp -r App/usr/lib/pentablet/{conf,doc,UI} $out/opt
    cp -r App/lib $out/lib
    cp App/usr/lib/pentablet/PenTablet $out/bin
    cp -r App/usr/share $out

    runHook postInstall
  '';
})
```

Note that when building this package you have to use pkgs.libsForQt5.callPackage instead of pkgs.callPackage"
