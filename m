From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sturmflut: init at 0-unstable-2023-04-25
Date: Mon, 03 Jun 2024 18:48:07 +0000
Message-ID: <316460.c2145895174@nixpkgs.nixlore.dev>
In-Reply-To: <316460@nixpkgs.nixlore.dev>
References: <316460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316460#issuecomment-2145895174
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, @zebreus, for the extra effort to put up a separate branch for me to test and for including instructions how to test it; very, **very** helpful and very, **very** much appreciated! 💯

The changes you propose fix the darwin build 🎉
Happy to help test further if that would be helpful, although being unfamiliar with sturmflut and pixelflut I'd appreciate some instructions on how to do so…

`nix build github:zebreus/nixpkgs/test-sturmflut-darwin#sturmflut --print-build-logs`
```sh
source> trying https://github.com/zebreus/sturmflut/archive/292bb5b1c5153acc45bfd32f17374e9731cd8ca5.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100  8511    0  8511    0     0  10902      0 --:--:-- --:--:-- --:--:-- 29147
source> unpacking source archive /private/tmp/nix-build-source.drv-0/292bb5b1c5153acc45bfd32f17374e9731cd8ca5.tar.gz
sturmflut> Running phase: unpackPhase
sturmflut> unpacking source archive /nix/store/fbjh60jglwbnlggnfr0fgd793yimbnrx-source
sturmflut> source root is source
sturmflut> Running phase: patchPhase
sturmflut> Running phase: updateAutotoolsGnuConfigScriptsPhase
sturmflut> Running phase: configurePhase
sturmflut> no configure script, doing nothing
sturmflut> Running phase: buildPhase
sturmflut> build flags: SHELL=/nix/store/60qp4q78hlg1fsvq4np6iv0gpqrl4v4p-bash-5.2p26/bin/bash
sturmflut> rm -f sturmflut
sturmflut> clang -Ofast -Wall -march=native -pthread -DIMAGICK=7 image.c network.c main.c progress.c -lpthread `pkg-config --cflags --libs MagickWand` -o sturmflut
sturmflut> Running phase: installPhase
sturmflut> install flags: SHELL=/nix/store/60qp4q78hlg1fsvq4np6iv0gpqrl4v4p-bash-5.2p26/bin/bash DESTDIR=\$\(out\) install
sturmflut> install -Dm755 sturmflut /nix/store/p39zy15r7hh1s20hi6rff896smvrp3gx-sturmflut-0-unstable-2024-06-03/bin/sturmflut
sturmflut> Running phase: fixupPhase
sturmflut> checking for references to /private/tmp/nix-build-sturmflut-0-unstable-2024-06-03.drv-0/ in /nix/store/p39zy15r7hh1s20hi6rff896smvrp3gx-sturmflut-0-unstable-2024-06-03...
sturmflut> patching script interpreter paths in /nix/store/p39zy15r7hh1s20hi6rff896smvrp3gx-sturmflut-0-unstable-2024-06-03
sturmflut> stripping (with command strip and flags -S) in  /nix/store/p39zy15r7hh1s20hi6rff896smvrp3gx-sturmflut-0-unstable-2024-06-03/bin
```
```sh
% ./result/bin/sturmflut
Please specify a host to send to
USAGE: ./result/bin/sturmflut <host> [file to send] [-p <port>] [-a <source ip address>] [-i <0|1>] [-t <number of threads>] [-m] [-o <offset-spec>] [-O] [-s <percentage>] [-S] [-h]
```
