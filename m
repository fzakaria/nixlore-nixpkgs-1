From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: fix dependencies on Darwin/Clang16
Date: Sun, 31 Mar 2024 02:24:54 +0000
Message-ID: <298957.c2028531843@nixpkgs.nixlore.dev>
In-Reply-To: <298957@nixpkgs.nixlore.dev>
References: <298957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298957#issuecomment-2028531843
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this is an artifact of compiling the test program `fpubits` with `-O3`?

Explicitly setting `-ffp-contract=off` no longer results in a warning — I looked at how [MacPorts](https://github.com/macports/macports-ports/commit/3747493ba2cc218aa8e90ba9dd0895ece8bdae45) packages `sympow`, and it appears they restrict to a very old version of Clang to avoid the default `-ffp-contract=on`.

```
CFLAGS for SYMPOW:  -std=gnu17 -fno-fast-math -ffp-contract=off 
The double precision of your FPU is 53 bits.
```

> On x86_64-darwin, ofBorg reports the error below while building sympow.

The generated `.gp` files don't seem to be well formed, but I guess there are no errors on Linux (including `aarch64-linux`?). Nothing seems to be wrong with PARI (which, incidentally, is also compiled with `-ffp-contract=off`, and outputs `The internal word representation of a double is not needed (64bit)` during its `configurePhase`). Unfortunately [generate.c](https://gitlab.com/rezozer/forks/sympow/-/blob/7fd4d97cabc07951200b98ee841afc4151c2c287/generate.c), which generates the `.gp` files, is effectively obfuscated (at least for me), so fixing these errors could be difficult.

I'm out of ideas at the moment, but would be happy to circle back to this if anyone could suggest a new lead.
