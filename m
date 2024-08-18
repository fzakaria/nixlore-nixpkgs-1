From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: update darwin support patch to 11.5.0
Date: Sun, 18 Aug 2024 14:26:24 +0000
Message-ID: <335554.c2295282248@nixpkgs.nixlore.dev>
In-Reply-To: <335554@nixpkgs.nixlore.dev>
References: <335554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335554#issuecomment-2295282248
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
applying patch /nix/store/bjrbks6mdbdvws4whg92c9zd2hbgasd1-libgcc-aarch64-darwin-detection.patch
patching file libgcc/config.host
Hunk #1 FAILED at 227.
1 out of 1 hunk FAILED -- saving rejects to file libgcc/config.host.rej
patching file libgcc/config/t-darwin-rpath
Hunk #1 FAILED at 2.
1 out of 1 hunk FAILED -- saving rejects to file libgcc/config/t-darwin-rpath.rej
```

Aha, that looks like a different stale patch:

```
pkgs/development/compilers/gcc/patches/default.nix:++ optional (is11 && stdenv.isDarwin && stdenv.isAarch64) ./11/libgcc-aarch64-darwin-detection.patch
```
