From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: runtime crash on x86_64-linux
Date: Wed, 29 Jan 2025 17:42:37 +0000
Message-ID: <377778.c2622423653@nixpkgs.nixlore.dev>
In-Reply-To: <377778@nixpkgs.nixlore.dev>
References: <377778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377778#issuecomment-2622423653
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to debug the issue with @heph2 and reduced the issue to a build-time issue. The error actually happens at runtime and shows itself because of the `checkInstallPhase` that calls the executable.

This expression builds on my computer and does not build on his:

```nix
let
  pkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/360076da02294de3e19ede4c7669b12b4eadae57.tar.gz";
    sha256 = "sha256:0sgpkq3bghl66a6z1gwjbylkafxxr16zgk77vkvs8zb8w8qggi7k";
  }) {};
in pkgs.google-cloud-sdk.withExtraComponents [
  pkgs.google-cloud-sdk.components.config-connector
]
```

This is my nix-info
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20241231.edf04b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
```
