From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC wrapper makes specifying some -march values for MIPS impossible
Date: Tue, 27 Feb 2024 19:54:23 +0000
Message-ID: <290621.c1967487759@nixpkgs.nixlore.dev>
In-Reply-To: <290621@nixpkgs.nixlore.dev>
References: <290621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290621#issuecomment-1967487759
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MIPS platform examples seem to be specific to single GCC architectures.   I'm not sure why that is.  But you don't have to use them — the sets in pkgsCross are only supposed to be examples, and the underlying mechanism is much more flexible.

This works fine:

```ShellSession
$ nix-shell --arg crossSystem '{config = "mips64-unknown-linux-gnuabi64";}' -p
$ mips64-unknown-linux-gnuabi64-gcc -march=r4300 test.c
```
