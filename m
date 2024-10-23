From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimblast: patch shebang in `.grimblast-wrapped`
Date: Wed, 23 Oct 2024 20:38:25 +0000
Message-ID: <350782.c2433399990@nixpkgs.nixlore.dev>
In-Reply-To: <350782@nixpkgs.nixlore.dev>
References: <350782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350782#issuecomment-2433399990
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So bash in buildInputs will trigger the shebang patching and we don't need to add it to the wrapper?

With `strictDeps` `patchShebangs` will look in `HOST_PATH` (when [`--host`](https://github.com/NixOS/nixpkgs/blob/2399b23c803b538dffb6ef5cfc6f915fae7c7a1e/pkgs/build-support/setup-hooks/patch-shebangs.sh#L145)) but [`initialPath`](https://github.com/NixOS/nixpkgs/blob/2399b23c803b538dffb6ef5cfc6f915fae7c7a1e/pkgs/stdenv/generic/setup.sh#L558-L563) or bins intended for [`PATH`](https://github.com/NixOS/nixpkgs/blob/2399b23c803b538dffb6ef5cfc6f915fae7c7a1e/pkgs/stdenv/generic/setup.sh#L799-L816) won't be in `HOST_PATH`

Add `NIX_DEBUG=1;` to the drv and you'll see these https://github.com/NixOS/nixpkgs/blob/5650eb70d1d8971fdbaad27b75912e2016d393e8/pkgs/stdenv/generic/setup.sh#L932-L934
`final host path: /nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin`
