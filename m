From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313: cython and pyliblo with liblo throws cython-0.29.37.1 not supported for interpreter python3.13 error
Date: Wed, 12 Mar 2025 05:33:22 +0000
Message-ID: <389149.c2716529064@nixpkgs.nixlore.dev>
In-Reply-To: <389149@nixpkgs.nixlore.dev>
References: <389149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389149#issuecomment-2716529064
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the `python3Packages.cython_0` pacakge—and thus build system—has [been disabled for Python 3.13 and greater](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/cython/0.nix#L40). However, the comment doesn't describe much about why it was disabled for version 3.13 or greater other than the following:

```
# error: too few arguments to function '_PyLong_AsByteArray'
```

Maybe more info can be gleamed by this commit: https://github.com/NixOS/nixpkgs/commit/a0c33425f12ecdfc3c456ff2d0d801a161e59eca by @mweinelt

For now, a potential "fix" is to use Python 3.12 when using modules that require the `cython_0` build system. However, I don't think this is a true fix as we should be able to use newer versions of Python with Cython as long as the libraries/modules support the newer versions of Python/Cython.
