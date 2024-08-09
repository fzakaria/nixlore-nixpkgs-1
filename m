From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Fri, 09 Aug 2024 06:43:47 +0000
Message-ID: <332752.c2277254663@nixpkgs.nixlore.dev>
In-Reply-To: <332752@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#issuecomment-2277254663
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I did some prototyping. Adding extra parameters for all possible `find` permutations is indeed bad and unsustainable: we won't be able to support all of them. For example, the current `excludePatterns` approach implicitly assumes case-insensitivity, but the name of the parameter does not.

Let's roll back to https://github.com/NixOS/nixpkgs/blob/994006d4896ba78acc2c36c2e88921b9a576f625/pkgs/build-support/compress-drv/default.nix#L57, rename `extraArgs` to `extraFindOperands` (so it's clear what the args are for) and proceed from there. Sorry for the back-end-forth.

Also, let's switch to `zstd -19`: we will be inline with brotli for compression ratio, but significantly less resource intensive.
