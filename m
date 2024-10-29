From: "GnRlLeclerc" <GnRlLeclerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.proxy-py: fix hash
Date: Tue, 29 Oct 2024 16:44:38 +0000
Message-ID: <352087.c2444816596@nixpkgs.nixlore.dev>
In-Reply-To: <352087@nixpkgs.nixlore.dev>
References: <352087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352087#issuecomment-2444816596
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `scikit-image` is not failing on `master` and Hydra [builds](https://hydra.nixos.org/eval/1809647?filter=scikit-image&compare=1809642&full=) are passing as well.

This is very strange, it does fail on my`x86_64-linux` nixos machine when building locally on the `master` branch of nixpkgs revision 963f723f4c5cf8267e0798630705eb87c1ac33fb, how can this happen? I'm confused...

Running `nix build .#python312Packages.scikit-image`
```
nix build .#python312Packages.scikit-image
error: hash mismatch in fixed-output derivation '/nix/store/xfr224fnxx4l8jqsmcab59bvxnkp9x6g-source.drv':
         specified: sha256-pn4YYGntG9C8mhECb7PYgN5wwicdlPcZu6Xn2M3iIKA=
            got:    sha256-icFYpuPF76imPxsRcbqvC03pHdGga2GUwvKqbeWg3+E=
error: 1 dependencies of derivation '/nix/store/8m5vr7jpmz5qvgbfs3jx75svfj9p3mqk-python3.12-proxy-py-2.4.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/svl1f987ywgg6jqb8q2ciawfl22wvyx3-python3.12-aiohttp-3.10.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/syv2dcz8m8bvvh9ccb54rqqigs64kasq-python3.12-fsspec-2024.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/phz4vrj501jq4bir5hvw9q9mcmhs59b8-python3.12-geoip2-4.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9sylclsxjnfbn2fg8rvr6y0yc99zgly8-python3.12-imageio-2.36.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kvwa1hw6508ianrqndk03sllc974azcr-python3.12-scikit-image-0.22.0.drv' failed to build
```
