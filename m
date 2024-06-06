From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: debase
Date: Thu, 06 Jun 2024 02:25:16 +0000
Message-ID: <317240.c2151300137@nixpkgs.nixlore.dev>
In-Reply-To: <317240@nixpkgs.nixlore.dev>
References: <317240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317240#issuecomment-2151300137
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked at the patches that debase made to ncurses, and they are significant enough that it seems worthwhile to use debases's vendored copy of ncurses instead of using nix's ncurses.

Also, debase has now changed its submodule URLs, which allows us to drop the GIT_CONFIG_* overrides. https://github.com/toasterllc/debase/pull/3

So here is a derivation that builds debase using debase's vendored ncurses and nix's libgit2:

```nix
{ darwin
, fetchFromGitHub
, lib
, libgit2
, stdenv
}:
stdenv.mkDerivation rec {
  pname = "debase";
  version = "2.2024-06-06";

  src = fetchFromGitHub {
    owner = "toasterllc";
    repo = "debase";
    rev = "4ea2c193bdeff6580ac623561ad81b008f2e34c7";
    hash = "sha256-CqeU8LZJ4hc8eOzoRD81Opp5RmUjDrkTdOZg15U+mE0=";
    fetchSubmodules = true;
    leaveDotGit = true;
  };

  patches = [
    ./debase-no-git.patch
    ./debase-no-xcrun.patch
    ./debase-no-vendored-libgit2.patch
  ];

  buildInputs = [
    libgit2
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.Foundation
  ];

  installPhase = ''
    mkdir -p $out/bin
    cp build-${if stdenv.isDarwin then "mac" else "linux"}/release/debase $out/bin
  '';

  enableParallelBuilding = true;

  makeFlags = [
    "ARCHS=${
    if stdenv.isx86_64 then
      "x86_64"
    else if stdenv.isAarch64 then
      "arm64"
    else
      abort "unsupported system: ${stdenv.system}"
    }"
  ];
}
```

[debase-no-xcrun.patch](https://github.com/user-attachments/files/15597976/debase-no-xcrun.patch)
[debase-no-git.patch](https://github.com/user-attachments/files/15597980/debase-no-git.patch)
[debase-no-vendored-libgit2.patch](https://github.com/user-attachments/files/15598801/debase-no-vendored-libgit2.patch)

I tested it on my aarch64-darwin laptop and it builds and runs and supports drag and drop.
