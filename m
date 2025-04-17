From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Thu, 17 Apr 2025 07:56:58 +0000
Message-ID: <394116.c2812100515@nixpkgs.nixlore.dev>
In-Reply-To: <394116@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#issuecomment-2812100515
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good but build is failing:

```
nix-build -A graphhopper

...

Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/j2q5xxx26c0dc0gcjizjcjb74r7dqdhh-graphhopper-dependencies
checking for references to /build/ in /nix/store/j2q5xxx26c0dc0gcjizjcjb74r7dqdhh-graphhopper-dependencies...
patching script interpreter paths in /nix/store/j2q5xxx26c0dc0gcjizjcjb74r7dqdhh-graphhopper-dependencies
error: build of '/nix/store/1mgg378g1v5x6gwq3g6ms2yrbiqfx546-graphhopper-dependencies.drv' on 'ssh-ng://im-builder.tail6adb8.ts.net' failed: hash mismatch in fixed-output derivation '/nix/store/1mgg378g1v5x6gwq3g6ms2yrbiqfx546-graphhopper-dependencies.drv':
         specified: sha256-UquZdPz535/JTsEj2hqIgYs+etEMQHjal18W4/dWLOw=
            got:    sha256-nNnVN6aB8q81JrvrwBV/wmSMPMf11wA9BLdlbcy+6AQ=
error: builder for '/nix/store/1mgg378g1v5x6gwq3g6ms2yrbiqfx546-graphhopper-dependencies.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/sj0rkmplkyn6q7ny5sss9fmki9bwyi7x-graphhopper-10.2.drv' failed to build
```
