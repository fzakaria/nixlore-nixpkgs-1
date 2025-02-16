From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Sun, 16 Feb 2025 20:12:16 +0000
Message-ID: <372403.r2619696826@nixpkgs.nixlore.dev>
In-Reply-To: <372403@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#pullrequestreview-2619696826
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose this derivation:

```nix
{
  asar,
  depotdownloader,
  dpkg,
  electron,
  fetchurl,
  lib,
  makeWrapper,
  nix-update-script,
  stdenv,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "bs-manager";
  version = "1.5.2";

  src =
    if stdenv.hostPlatform.system == "x86_64-linux" then
      fetchurl {
        url = "https://github.com/Zagrios/bs-manager/releases/download/v1.5.2/bs-manager_1.5.2_amd64.deb";
        hash = "sha256-rNqnEez56t4TPIKhljC0HEams2xhj6nB3CGW0CuQBKQ=";
      }
    else
      throw "BSManager is not available for your platform";

  nativeBuildInputs = [
    asar
    dpkg
    makeWrapper
  ];

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/opt/BSManager
    cp -r opt/BSManager/{locales,resources} $out/opt/BSManager
    cp -Tr usr/ $out

    # Some assets aren't included in the asar bundle. BSManager relies on
    # process.resourcesPath to load some of these assets, so we can't launch
    # the asar bundle directly
    asar extract $out/opt/BSManager/resources/app.asar $out/opt/BSManager/resources

    # Replace vendored DepotDownloader
    ln -sf "${lib.getExe depotdownloader}" $out/opt/BSManager/resources/assets/scripts/DepotDownloader

    # Update desktop Exec entry
    substituteInPlace $out/share/applications/bs-manager.desktop \
      --replace-fail Exec=/opt/BSManager/bs-manager Exec=bs-manager

    mkdir -p $out/bin
    makeWrapper ${lib.getExe electron} $out/bin/bs-manager \
      --add-flags $out/opt/BSManager/resources \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
      --inherit-argv0

    runHook postInstall
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    changelog = "https://github.com/Zagrios/bs-manager/blob/master/CHANGELOG.md";
    description = "Your Beat Saber Assistant";
    homepage = "https://github.com/Zagrios/bs-manager";
    license = lib.licenses.gpl3Only;
    mainProgram = "bs-manager";
    maintainers = with lib.maintainers; [ mistyttm Scrumplex ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
})
```

The major advantage here is that we replace all binaries where we can, which significantly reduces the need to patch binaries.
