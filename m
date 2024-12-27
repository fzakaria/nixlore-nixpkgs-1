From: "rjeli" <rjeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: octavePackages.ltfat (darwin)
Date: Fri, 27 Dec 2024 00:27:31 +0000
Message-ID: <368187.c2563192332@nixpkgs.nixlore.dev>
In-Reply-To: <368187@nixpkgs.nixlore.dev>
References: <368187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368187#issuecomment-2563192332
X-GitHub-Login: rjeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response, and happy holidays.

Unfortunately it seems to not work for me. I'm quite a nix noob, but I managed to piece together this `shell.nix`:

```nix
let
  pkgs = import (fetchTarball "https://github.com/KarlJoad/nixpkgs/archive/octavePackages.ltfat/fix-ld-error.tar.gz") {
    config.packageOverrides = pkgs: {
      arpack = pkgs.arpack.overrideAttrs (_: { doCheck = false; });
    };
  };
in pkgs.mkShell {
  buildInputs = with pkgs; [ octave octavePackages.ltfat ];
}
```

(now that I'm building from source, arpack seems to fail some post install tests, so I disable them).

If I then run `nix-shell` in this directory I get the same error, `ld: library not found for -loctinterp`.

I wish I could help more, especially since you don't have a machine available, but I'm not familiar with the octave build system either. Maybe [these](https://github.com/ltfat/ltfat/blob/35047bd982c3b7957a832dfea204ecfdc14a3397/oct/Makefile_unix#L39) lines are suspicious?? If you want me to test anything, I'm more than happy, either in this thread or on discord (`rjeli`) if synchronous comms are better.
