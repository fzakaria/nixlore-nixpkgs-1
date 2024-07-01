From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Mon, 01 Jul 2024 17:11:02 +0000
Message-ID: <292324.rc1661334151@nixpkgs.nixlore.dev>
In-Reply-To: <292324.r2151831550@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.r2151831550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1661334151
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/compress-drv.nix b/pkgs/build-support/compress-drv/compress-drv.nix

I think having each of these be their own file, rather than in the same attrset, would serve you well.

* `pkgs/build-support/compress-drv/default.nix`
* `pkgs/build-support/compress-drv/test.nix`
* `pkgs/build-support/compress-drv/web.nix`

The `web` variant builds on the `compressDrv` base in a standard way that fits in well with `callPackage`.
