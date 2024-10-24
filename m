From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Thu, 24 Oct 2024 10:35:43 +0000
Message-ID: <350909.c2434911357@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2434911357
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to add it into `nativeBuildInputs`, it didn't help:

```nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/24.05.tar.gz") { } }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs.buildPackages; [
    ncurses
    graalvm-ce
    sbt
    dotnet-sdk_7
    darwin.apple_sdk.frameworks.Foundation
  ];
}
```

Will try to play more
