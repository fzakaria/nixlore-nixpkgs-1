From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhubctl: fix darwin build
Date: Wed, 04 Dec 2024 08:08:05 +0000
Message-ID: <361491.c2516483586@nixpkgs.nixlore.dev>
In-Reply-To: <361491@nixpkgs.nixlore.dev>
References: <361491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361491#issuecomment-2516483586
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh I wasn't aware that it was already included in stdenv, but I had it added `nativeBuildInputs` because it would still fail to build without it. I double checked it now and it still does, here's the build output:
```
error: builder for '/nix/store/2l7mf1m653d9am2pfzqn828fjr2mvjwq-uhubctl-2.6.0.drv' failed with exit code 2;
       last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/r98vqsqpkqsdjlxj1snr6p24gqxxcghj-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/7dkrmf9gqhwl6cz766s26j3k4a6z0n00-bash-5.2p37/bin/bash
       > /nix/store/7dkrmf9gqhwl6cz766s26j3k4a6z0n00-bash-5.2p37/bin/bash: line 1: git: command not found
       > /nix/store/7dkrmf9gqhwl6cz766s26j3k4a6z0n00-bash-5.2p37/bin/bash: line 1: which: command not found
       > clang  -g -O0 -Wall -Wextra -std=c99 -pedantic -DPROGRAM_VERSION=\"2.6.0\" uhubctl.c -o uhubctl -lusb-1.0
       > uhubctl.c:33:10: fatal error: 'libusb.h' file not found
       > #include <libusb.h>
       >          ^~~~~~~~~~
       > 1 error generated.
       > make: *** [Makefile:41: uhubctl] Error 1
       For full logs, run 'nix log /nix/store/2l7mf1m653d9am2pfzqn828fjr2mvjwq-uhubctl-2.6.0.drv'.
```
