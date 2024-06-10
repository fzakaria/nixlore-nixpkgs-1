From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotenberg: init at 7.9.2
Date: Mon, 10 Jun 2024 18:02:16 +0000
Message-ID: <267419.c2158978477@nixpkgs.nixlore.dev>
In-Reply-To: <267419@nixpkgs.nixlore.dev>
References: <267419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267419#issuecomment-2158978477
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated it to the latest version, and TRIED to enable doCheck, but it's not possible. I had a list of 20 disabled tests, and there was still more to disable....

Expression here

```nix
{ lib
, buildGoModule
, chromium
, fetchFromGitHub
, libreoffice
, makeWrapper
, pdftk
, qpdf
, unoconv
, exiftool
}:

buildGoModule rec {
  pname = "gotenberg";
  version = "8.6.0";

  src = fetchFromGitHub {
    owner = "gotenberg";
    repo = "gotenberg";
    rev = "refs/tags/v${version}";
    hash = "sha256-YzFuOvFHoRIfCQG7JlGd1+z70JR3PhZUxoZwVXL4D3Y=";
  };

  vendorHash = "sha256-YdY7XF/TlR7hjgqCKRHd6B+G0jTvBzAzAG29pLK9Q00=";

  doCheck = false;

  nativeBuildInputs = [ makeWrapper ];

  ldflags = [
    "-s"
    "-w"
    "-X github.com/gotenberg/gotenberg/v7/cmd.Version=${version}"
  ];

  preFixup = ''
    wrapProgram $out/bin/gotenberg \
      --set CHROMIUM_BIN_PATH "${chromium}/bin/chromium" \
      --set LIBREOFFICE_BIN_PATH "${libreoffice}/lib/libreoffice/program/soffice.bin" \
      --set PDFTK_BIN_PATH "${pdftk}/bin/pdftk" \
      --set QPDF_BIN_PATH "${qpdf}/bin/qpdf" \
      --set UNOCONVERTER_BIN_PATH "${unoconv}/bin/unoconv" \
      --set EXIFTOOL_BIN_PATH "${exiftool}/bin/exiftool"
  '';

  meta = with lib; {
    description = "Converts numerous document formats into PDF files";
    homepage = "https://github.com/gotenberg/gotenberg";
    license = licenses.mit;
    maintainers = with maintainers; [ elohmeier ];
  };
}
```

EDIT: bumped to 8.6.0, fixed new envvar requirements.
