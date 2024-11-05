From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU-cobol is not providing binaries
Date: Tue, 05 Nov 2024 10:41:36 +0000
Message-ID: <353642.c2456828871@nixpkgs.nixlore.dev>
In-Reply-To: <353642@nixpkgs.nixlore.dev>
References: <353642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353642#issuecomment-2456828871
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you re-run with -v?
> 
> Also could we please switch to code-tagged log output instead of screenshots? Think about the cli people please.

The reason for the freeze was it was trying to use a binary cache, who's domain (duckdns.org) seems to be blocked in uni network.

This is the new output after replacing `buildInputs` with `nativeBuildInputs` and disabling that substituter:
``` 
this derivation will be built:
  /nix/store/i7q1km2j9b2627rp0byv7gyw4azg99im-hello-world-cobol.drv
building '/nix/store/i7q1km2j9b2627rp0byv7gyw4azg99im-hello-world-cobol.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/pvnr6nv9v49cd3wywrczg31v9wrmw7zl-HelloWorld
source root is HelloWorld
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
/nix/store/479jddljb3spih04qb01qlyv39qb2zn9-stdenv-linux/setup: line 1585: cobc: command not found
error: builder for '/nix/store/i7q1km2j9b2627rp0byv7gyw4azg99im-hello-world-cobol.drv' failed with exit code 127;
       last 9 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/pvnr6nv9v49cd3wywrczg31v9wrmw7zl-HelloWorld
       > source root is HelloWorld
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > /nix/store/479jddljb3spih04qb01qlyv39qb2zn9-stdenv-linux/setup: line 1585: cobc: command not found
       For full logs, run 'nix log /nix/store/i7q1km2j9b2627rp0byv7gyw4azg99im-hello-world-cobol.drv'.
 ```
