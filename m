From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jaxlib: fetchAttrs reproducibility
Date: Thu, 22 Aug 2024 16:38:40 +0000
Message-ID: <323681.c2305195169@nixpkgs.nixlore.dev>
In-Reply-To: <323681@nixpkgs.nixlore.dev>
References: <323681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323681#issuecomment-2305195169
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok yes it is the hash, and I'd assume it is the same unpinned URL issue. I can backport the change in a few days unless someone else does it first
```
ss@ubuntu:~$ nix build github:NixOS/nixpkgs/staging-next-24.05#python3Packages.jaxlib-build -j0
error: build of '/nix/store/azrkbn4fp2lr67lm7mg34dc917b3hjwj-bazel-build-jaxlib-0.4.28-deps.tar.gz.drv' on 'ssh://someone@aarch64.nixos.community' failed: hash mismatch in fixed-output derivation '/nix/store/azrkbn4fp2lr67lm7mg34dc917b3hjwj-bazel-build-jaxlib-0.4.28-deps.tar.gz.drv':
         specified: sha256-P5JEmJljN1DeRA0dNkzyosKzRnJH+5SD2aWdV5JsoiY=
            got:    sha256-8HEKP0ttuaY+Et45+AzIbHCXj97OeMzq5m5sJPF3h2Y=
```
Side note, I could build `jaxlib-build.src` directly somehow:
```
ss@ubuntu:~$ nix build github:NixOS/nixpkgs/staging-next-24.05#python3Packages.jaxlib-build.src -j0
error:
       … while evaluating the flake output attribute 'legacyPackages.aarch64-linux.python3Packages.jaxlib-build.src'

       error: string '/nix/store/kv5apk05w01g67r4cfxd2vs2k3dvrgxp-bazel-build-jaxlib-0.4.28/jaxlib-0.4.28-cp311-cp311-manylinux2014_aarch64.whl' has context with the output 'out' from derivation '/nix/store/rksyil5dgyi5s83mgiwv40ynnialjg90-bazel-build-jaxlib-0.4.28.drv', but the string is not the right placeholder for this derivation output. It should be '/nix/store/kv5apk05w01g67r4cfxd2vs2k3dvrgxp-bazel-build-jaxlib-0.4.28'
ss@ubuntu:~$ nix build github:NixOS/nixpkgs/staging-next-24.05#python3Packages.jaxlib-build -j0
```
