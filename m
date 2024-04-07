From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: oxyromon
Date: Sun, 07 Apr 2024 01:13:49 +0000
Message-ID: <302098.c2041260498@nixpkgs.nixlore.dev>
In-Reply-To: <302098@nixpkgs.nixlore.dev>
References: <302098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302098#issuecomment-2041260498
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @keenanweaver . I wrote this derivation so far:
`oxyromon` has a server cargo feature to enable WebUI so I will try to create a nix module to customize the installation process. Would you mind testing the build so far. And I will keep you updated
```nix
{ lib
, fetchFromGitHub
, rustPlatform

, makeWrapper
, pkg-config


, bchunk
, cdrkit
, ctrtool
, dolphin
, mame
, maxcso
, nsz
, p7zip
, wiimms-iso-tools
}:

let
  use_native_tls = false;
in

rustPlatform.buildRustPackage rec {
  pname = "oxyromon";
  version = "0.18.1";

  src = fetchFromGitHub {
    owner = "alucryd";
    repo = "oxyromon";
    rev = "${version}";
    hash = "sha256-+h1FjQrAqainrBiSLOCCpC3XsAAGaaqjCGK8sbXMXgI=";
  };

  cargoHash = "sha256-R/C6moL/H46Z42MjY4bP/29XgParE3aeYNb0lbe3Gm4=";

  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];
  buildInputs = [
    bchunk
    cdrkit
    ctrtool
    dolphin
    p7zip
    mame.tools
    maxcso
    nsz
    wiimms-iso-tools
  ];
  dontWrapQtApps = true;
  postInstall = ''
    wrapProgram $out/bin/oxyromon \
      --prefix PATH : ${lib.makeBinPath buildInputs} \
  '';

  # Apparently requires internet
  doCheck = false;

  meta = with lib; {
    homepage = "https://github.com/alucryd/oxyromon";
    description = "Rusty ROM organizer";
    longDescription = ''
      oxyROMon is a cross-platform opinionated CLI ROM organizer written in Rust.
      Like most ROM managers, it checks ROM files against known good databases.
      It is designed with archiving in mind, as such it only supports original and lossless ROM formats.
      It can however export in various popular lossy formats, leaving the lossless ROM files untouched.
      Sorting can be done in regions mode, in so-called 1G1R mode, or both.
      Console, computer and arcade (WIP) systems are supported using Logiqx DAT files.
      The first two require No-Intro or Redump DAT files, while the latter makes use MAME or FBNeo DAT files.
    '';
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ ByteSudoer ];
    platforms = platforms.unix;
  };

}
```
