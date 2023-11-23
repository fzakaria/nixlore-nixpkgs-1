From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation from x86_64 to x86_64 with custom gcc arch/tune fails
Date: Thu, 23 Nov 2023 14:17:59 +0000
Message-ID: <268767.c1824512878@nixpkgs.nixlore.dev>
In-Reply-To: <268767@nixpkgs.nixlore.dev>
References: <268767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268767#issuecomment-1824512878
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin stdenv adapters stuff seems to be broken. Doing it this way in latest nixos-unstable (global overlay):
```
self: super: {
    stdenv = super.withCFlags [ "-O3" "-march=znver2" "-mtune=znver2" "-flto" ] super.stdenv;
}
```
always results in error
```
error: The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: NIX_CFLAGS_COMPILE`
```
I've tried other adapters mentioned [here](https://discourse.nixos.org/t/building-packages-with-cflags-gentoo-style/6173), it's all the same

As for `localSystem`, I think last time I tried it just built optimized packages locally, but normal packages were copied to target. Same goes for overlays (that's why crossOverlays). It could be that I simply forgot to reboot though, I am going to retest.

But anyways, `man  nixos-rebuild` has such line:
```
--target-host host
...
Note that nixos-rebuild honors the nixpkgs.crossSystem setting of the given configuration but disregards the  true  architecture  of  the  target host. Hence the nixpkgs.crossSystem setting has to match the target platform or else activation will fail.
```
It implies that `crossSystem` should be used, not `localSystem`.
