From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libliftoff: 0.4.1 -> 0.5.0
Date: Sat, 29 Jun 2024 13:31:52 +0000
Message-ID: <316855.c2198193824@nixpkgs.nixlore.dev>
In-Reply-To: <316855@nixpkgs.nixlore.dev>
References: <316855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316855#issuecomment-2198193824
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this way of `callPackages / callPackage` indirection (or attribute clobber in `...`?) broke `override`. For example I fail to apply `stdenv` override:

```
$ nix-instantiate --expr --expr 'with import ./. {}; libliftoff_0_4.override { stdenv = gccStdenv; }'
/nix/store/185av8syv4aim43yf3fsi6p02y1xdamf-libliftoff-0.4.1.drv

$ nix-instantiate --expr --expr 'with import ./. {}; libliftoff_0_4.override { stdenv = clangStdenv; }'
/nix/store/185av8syv4aim43yf3fsi6p02y1xdamf-libliftoff-0.4.1.drv
```

Those are expected to be different derivations.
