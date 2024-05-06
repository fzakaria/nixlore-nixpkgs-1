From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Mon, 06 May 2024 00:08:03 +0000
Message-ID: <308854.rc1590452747@nixpkgs.nixlore.dev>
In-Reply-To: <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1590452747
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creality-print/package.nix b/pkgs/by-name/cr/creality-print/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    homepage = "https://www.creality.com";
> +    changelog = "https://github.com/CrealityOfficial/CrealityPrint/releases/tag/v${releaseNotesVersion}";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ afresquet ];
> +    mainProgram = "creality-print";
> +  };
> +}

Test out on `x86_64-linux` and `aarch64-darwin`

```suggestion
{
  lib,
  stdenv,
  undmg,
  fetchurl,
  makeDesktopItem,
  appimageTools,
}:
let
  pname = "creality-print";
  version = if stdenv.isLinux then "4.3.7.6627" else "4.3.8.6984";
  versionChangelog = lib.concatStringsSep "." (lib.take 3 (lib.splitString "." version));

  src = fetchurl {
    url =
      let
        basePart = "https://file2-cdn.creality.com/file";
        fileHash =
          if stdenv.isLinux then "05a4538e0c7222ce547eb8d58ef0251e" else "8dcd085c64cc389dacd21cd851593d42";
        suffix = if stdenv.isLinux then "x86_64-Release.AppImage" else "macx-Release.dmg";
      in
      "${basePart}/${fileHash}/Creality_Print-v${version}-${suffix}";

    hash =
      if stdenv.isLinux then
        "sha256-WUsL7UbxSY94H4F1Ww8vLsfRyeg2/DZ+V4B6eH3M6+M="
      else
        "sha256-0v6/aNzgEf+jF4N+XmPWcpzdJUiUujQSmlcRiGm1z5E=";
  };

  desktopItem = makeDesktopItem {
    name = pname;
    exec = pname;
    terminal = false;
    desktopName = "Creality Print";
    comment = meta.description;
    categories = [ "Utility" ];
  };

  linuxDerivation = appimageTools.wrapType2 {
    inherit pname version src;

    desktopItems = [ desktopItem ];

    meta = meta;
  };

  darwinDerivation = stdenv.mkDerivation {
    inherit pname version src;

    nativeBuildInputs = [ undmg ];

    sourceRoot = "Creality Print.app";

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/Applications/Creality Print.app"
      cp -R . "$out/Applications/Creality Print.app"

      runHook postInstall
    '';

    meta = meta;
  };

  meta = {
    changelog = "https://github.com/CrealityOfficial/CrealityPrint/blob/${versionChangelog}/README.md";
    description = "Creality 3D Printing Slicing Software";
    homepage = "https://www.creality.com";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ afresquet ];
  };
in
if stdenv.isLinux then linuxDerivation else darwinDerivation
```
