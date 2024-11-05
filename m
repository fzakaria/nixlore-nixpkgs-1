From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Tue, 05 Nov 2024 21:30:40 +0000
Message-ID: <353709.c2458187397@nixpkgs.nixlore.dev>
In-Reply-To: <353709@nixpkgs.nixlore.dev>
References: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709#issuecomment-2458187397
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated further and I narrowed it down to something between these commits:

broken 4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0 2024-10-18 [1809433](https://hydra.nixos.org/eval/11809433)
good a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c 2024-10-14 [1809364](https://hydra.nixos.org/eval/1809364)

Tested as the input for a NixOS VM with a fixed `nix.package = pkgs.nixVersions.nix_2_24;` and always trying to build `nix build -L --rebuild github:nixos/nixpkgs/nixos-unstable#pgadmin4` 
With the broken commit, this stalls. With the good commit this continues on and builds. Since the derivation to build is fixed (and so are all the inputs e.g. yarn or node), this obviously has something to do with the build environment. And this changed between those commits.

I haven't found an easy culprit with `git --diff`, yet.
