From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Wed, 04 Feb 2026 22:43:31 +0000
Message-ID: <267311.c3850111261@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-3850111261
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't feel right:
> 
> ```
> /nix/store/4d39hzhiafjd9a7bhwgx71pf107jam7f-qtwebengine-aarch64-unknown-linux-gnu-5.15.19.drv
> └───/nix/store/vqipnyd68wllhxm06aa0a1a57rs4vrsk-ffmpeg-aarch64-unknown-linux-gnu-7.1.3.drv
>     └───/nix/store/yp8hidwx2mx1ih08aqqp7pah0dgs3r5h-v4l-utils-aarch64-unknown-linux-gnu-1.32.0.drv
>         └───/nix/store/s2bqx6qwch94g60axz84zs6d3cp9sjx2-qtbase-6.10.1.drv
>             └───/nix/store/vkw73c46w1lkcx5vl5wa0519scahnadq-qttranslations-6.10.1.drv
>                 └───/nix/store/5wpq717cais7avynrwvx2p7hhcn51b9w-qttools-6.10.1.drv
>                     └───/nix/store/48w6gal7n8r59bnkwiqg8n94l81zvs8x-qtbase-6.10.1.drv
> ```
> 
> *sigh*
> 
> https://github.com/NixOS/nixpkgs/blob/bf922a59c5c9998a6584645f7d0de689512e444c/pkgs/by-name/v4/v4l-utils/package.nix#L113-L117
> 
> (Just an excessive build time dependency for `libv4l`, but probably something to look into for Qt6.)

This build time dependency doesn't necessarily create a dependency in the build result between `qt6.v4l-utils` to `buildPackages.qt6.qtbase`. Have you tried building these derivations?
