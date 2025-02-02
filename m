From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.26 -> 0.27.0
Date: Sun, 02 Feb 2025 19:52:27 +0000
Message-ID: <378176.rc1938565131@nixpkgs.nixlore.dev>
In-Reply-To: <378176.rc1936959971@nixpkgs.nixlore.dev>
References: <378176@nixpkgs.nixlore.dev> <378176.rc1936959971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378176#discussion_r1938565131
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -35,33 +35,20 @@
> [...]
> -      url = "mirror://mozilla/firefox/releases/${version}esr/source/firefox-${version}esr.source.tar.xz";
> -      sha256 = "0lyg65v380j8i2lrylwz8a5ya80822l8vcnlx3dfqpd3s6zzjsay";
> -    };
> -    patches = (old.patches or [ ]) ++ [
> -      ./spidermonkey-cargo-toml.patch
> -    ];
> -  });
> -in

Looks like there were some issues with the SpiderMonkey minor version when updating to 0.0.24 (#114031). For 0.27.0, the global `spidermonkey_115` worked fine for me. It also looks like upstream removed the minor version check they used to have and only checks the major version now (see [this commit](https://gitea.wildfiregames.com/0ad/0ad/commit/762c686a0deda7d9ce21649cb8a9f3f4896a8080)), so maybe that means we should not pin the minor version anymore?
