From: "dansbandit" <dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: oxyromon
Date: Mon, 06 Jan 2025 20:09:14 +0000
Message-ID: <302098.c2573837403@nixpkgs.nixlore.dev>
In-Reply-To: <302098@nixpkgs.nixlore.dev>
References: <302098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302098#issuecomment-2573837403
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ByteSudoer Can you create a PR for this? `oxyromon info` seems to be fixed.

```
{
  lib,
  fetchFromGitHub,
  rustPlatform,
  makeWrapper,
  pkg-config,
  bchunk,
  cdrkit,
  ctrtool,
  dolphin-emu,
  flips,
  mame,
  maxcso,
  nsz,
  p7zip,
  wiimms-iso-tools,
  xdelta,
}:

let
  use_native_tls = false;
in

rustPlatform.buildRustPackage rec {
  pname = "oxyromon";
  version = "0.20.1";

  src = fetchFromGitHub {
    owner = "alucryd";
    repo = "oxyromon";
    rev = "${version}";
    hash = "sha256-34b4XkhKcrlMcmKGyz1doGJ6x1zsU1YN0sDYThN+EHo=";
  };

  cargoHash = "sha256-B70EdG15MsjYO3+R774Zs6/0SIkF0RLmS3uw9RjFjZE=";

  useFetchCargoVendor = true;

  nativeBuildInputs = [
    makeWrapper
    pkg-config
  ];
  buildInputs = [
    bchunk
    cdrkit
    ctrtool
    dolphin-emu
    flips
    mame.tools
    maxcso
    nsz
    p7zip
    wiimms-iso-tools
    xdelta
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
    mainProgram = "oxyromon";
  };

}
```

```
$ ./result/bin/oxyromon info
Version: 0.20.1

Dependencies:
  7-zip: found (17.05)
  bchunk: found (1.2.2)
  chdman: found (0.270)
  ctrtool: found (1.2.0)
  dolphin-tool: found (unknown)
  flips: found (unknown)
  maxcso: found (1.13.0)
  nsz: found (unknown)
  wit: found (3.05a)
  xdelta3: found (3.1.0)

Systems: 0
Games: 0
Roms: 0
```
