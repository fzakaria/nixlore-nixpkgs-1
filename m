From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-ffmpeg-codecs on aarch64
Date: Sun, 21 Apr 2024 12:06:26 +0000
Message-ID: <304751.c2068020101@nixpkgs.nixlore.dev>
In-Reply-To: <304751@nixpkgs.nixlore.dev>
References: <304751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2068020101
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

p.s. something like this would work:

```
{ squashfsTools, fetchurl, lib, stdenv }:

stdenv.mkDerivation rec {
  pname = "chromium-codecs-ffmpeg-extra";
  version = "124.0.6367.60";

  filename = if stdenv.isx86_64 then "XKEcBqPM06H1Z7zGOdG5fbICuf8NWK5R_2828.snap" else "XKEcBqPM06H1Z7zGOdG5fbICuf8NWK5R_2822.snap";
  src = fetchurl {
    url = "https://api.snapcraft.io/api/v1/snaps/download/${filename}";
    hash = if stdenv.isx86_64 then "sha256-7kSqb5MYZoTDzqkwP/47fkCtULGUeZvUis+SKQB39Q4=" else "sha256-DyguGWdzVTwRaCI7pfya2iHkftkCrUgrtakie6jakXs=";
  };

  buildInputs = [ squashfsTools ];

  unpackPhase = ''
    unsquashfs -dest . $src
  '';

  installPhase = ''
    install -vD usr/lib/chromium-browser/libffmpeg.so $out/lib/libffmpeg.so
  '';

  meta = with lib; {
    description = "Additional support for proprietary codecs for Vivaldi";
    homepage    = "https://ffmpeg.org/";
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    license     = licenses.lgpl21;
    maintainers = with maintainers; [ betaboon cawilliamson fptje ];
    platforms   = [ "x86_64-linux" "aarch64-linux" ];
  };
}
```
