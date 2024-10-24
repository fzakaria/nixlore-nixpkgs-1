From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Thu, 24 Oct 2024 12:02:00 +0000
Message-ID: <350909.c2435088718@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2435088718
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This didn't work:

```nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/24.05.tar.gz") { } }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs.buildPackages; [
    ncurses

    (graalvm-ce.overrideDerivation (oldAttrs: {
                name = "graalvm-customized";
                buildInputs = oldAttrs.buildInputs ++ [ darwin.apple_sdk.frameworks.Foundation ];
              }))

    sbt
    dotnet-sdk_7
    darwin.apple_sdk.frameworks.Foundation
  ];
}
```

This didn't work either:

```nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/24.05.tar.gz") { } }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs.buildPackages; [
    ncurses

    (graalvm-ce.overrideDerivation (oldAttrs: {
                name = "graalvm-customized";
                nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ darwin.apple_sdk.frameworks.Foundation ];
              }))

    sbt
    dotnet-sdk_7
    darwin.apple_sdk.frameworks.Foundation
  ];
}
```

Regarding the sandbox - I've tried to run `nix-shell` with `--impure`, it doesn't change anything. Not sure if that's what you are talking about.
