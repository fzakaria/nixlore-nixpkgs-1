From: "Bitbitti" <Bitbitti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup script fails with '$'\r': command not found' error, preventing package builds
Date: Thu, 05 Sep 2024 12:49:02 +0000
Message-ID: <339726.c2331561731@nixpkgs.nixlore.dev>
In-Reply-To: <339726@nixpkgs.nixlore.dev>
References: <339726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339726#issuecomment-2331561731
X-GitHub-Login: Bitbitti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your quick response. Here is the custom package derivation I'm trying to build, along with the preparation script:

1. The derivation file (default.nix):

```nix
{ stdenv
, lib
, fetchurl
, dpkg
, makeWrapper
, autoPatchelfHook
, cups
, libusb1
, libtool
, glib
, glibc
, gnused
, gnutar
, gzip
, dos2unix
}:

stdenv.mkDerivation rec {
  pname = "canon-cups-ufr2-custom";
  version = "5.70";

  src = fetchurl {
    url = "https://gdlp01.c-wss.com/gds/4/0100010264/01/linux-UFRII-drv-v370-uken-07.tar.gz";
    sha256 = "01nxpg3h1c64p5skxv904fg5c4sblmif486vkij2v62wwn6l65pz";
  };

  nativeBuildInputs = [ dpkg makeWrapper autoPatchelfHook gnutar gzip gnused dos2unix ];
  buildInputs = [ cups libusb1 libtool glib glibc ];

  unpackPhase = ''
    runHook preUnpack
    ${gnutar}/bin/tar xzf $src
    find . -type f -exec ${dos2unix}/bin/dos2unix {} +
    cd linux-UFRII-drv-v370-uken
    ${gnutar}/bin/tar xzf Sources/cndrvcups-lb-3.70-1.tar.gz
    find . -type f -exec ${dos2unix}/bin/dos2unix {} +
    runHook postUnpack
  '';

  buildPhase = ''
    runHook preBuild
    find . -type f -exec ${dos2unix}/bin/dos2unix {} +
    echo "No build required"
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/lib/cups/filter
    mkdir -p $out/share/cups/model

    cp ${./pstoufr2cpca} $out/lib/cups/filter/
    chmod +x $out/lib/cups/filter/pstoufr2cpca
    ${dos2unix}/bin/dos2unix $out/lib/cups/filter/pstoufr2cpca

    PPD_PATH=$(find . -name "*C5870*.ppd")
    if [ -n "$PPD_PATH" ]; then
      cp $PPD_PATH $out/share/cups/model/
      find $out/share/cups/model -type f -exec ${dos2unix}/bin/dos2unix {} +
    else
      echo "Error: PPD file not found"
      exit 1
    fi

    if [ -d "libs" ]; then
      cp -r libs/* $out/lib/
    elif [ -d "cndrvcups-lb-3.70/libs" ]; then
      cp -r cndrvcups-lb-3.70/libs/* $out/lib/
    else
      echo "Error: Library directory not found"
      exit 1
    fi
    find $out -type f -exec ${dos2unix}/bin/dos2unix {} +
    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/lib/cups/filter/pstoufr2cpca \
      --prefix LD_LIBRARY_PATH : $out/lib
  '';

  meta = with lib; {
    description = "Canon UFR II / UFRII LT Printer Driver for Linux";
    homepage = "https://www.canon.it/support/consumer_products/products/fax__multifunctionals/laser/imagerunner_series/imagerunner-dx-c5870i.html";
    license = licenses.unfree;
    platforms = platforms.linux;
  };
}
The preparation script (pstoufr2cpca):
#!/bin/sh

# Set the library path to include the directory where the Canon libraries are installed
export LD_LIBRARY_PATH="/nix/store/path-to-canon-libs:$LD_LIBRARY_PATH"

# Execute the original pstoufr2cpca binary
exec /nix/store/path-to-original-pstoufr2cpca "$@"
Note: In the preparation script, /nix/store/path-to-canon-libs and /nix/store/path-to-original-pstoufr2cpca should be replaced with the actual paths in your Nix store. These paths are typically determined at build time.
The error occurs when trying to build this package. Let me know if you need any additional information or clarification about this derivation or the preparation script.
