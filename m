From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.57 -> 0.107.61
Date: Tue, 27 Jan 2026 12:26:54 +0000
Message-ID: <393454.c3804944134@nixpkgs.nixlore.dev>
In-Reply-To: <393454@nixpkgs.nixlore.dev>
References: <393454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393454#issuecomment-3804944134
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @liquidnya, i just tested the update script and it now works again but thank you for the comment. Is your solution with `--pure -I nixpkgs=. -i` more flexible?

@rhoriguchi I prefer `--pure` such that I know the script runs on my machine and also on other users machines; provided they have an internet connection to prefetch files etc.

In #479368 I could not run the initial update script, because my `NIX_PATH` on my machine was set to `nixpkgs=flake:nixpkgs`, but it worked for other people.

And so adding `--pure` to the `nix-shell` requires `-I nixpkgs=.` to `nix-prefetch`.

Because without extra arguments or also with `--option extra-experimental-features flakes`, `nix-shell maintainers/scripts/update.nix --argstr package hytale-launcher` causes this error for me:
```
nix-shell maintainers/scripts/update.nix --argstr package hytale-launcher

Going to be running update for following packages:
 - hytale-launcher-2026.01.16-2e2291a

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - hytale-launcher-2026.01.16-2e2291a: UPDATING ...
 - hytale-launcher-2026.01.16-2e2291a: ERROR

--- SHOWING ERROR LOG FOR hytale-launcher-2026.01.16-2e2291a ----------------------

error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
this derivation will be built:
  /nix/store/lh1bdwxfxdvs8zhd8clwlj4jydcvc33b-source.drv
error: derivation '/nix/store/lh1bdwxfxdvs8zhd8clwlj4jydcvc33b-source.drv' requested impure path '/bin/sh', but it was not in allowed-impure-host-deps
update-source-version: error: Couldn't figure out new hash of 'hytale-launcher.src'!


--- SHOWING ERROR LOG FOR hytale-launcher-2026.01.16-2e2291a ----------------------
The update script for hytale-launcher-2026.01.16-2e2291a failed with exit code 1
```

With `-I nixpkgs=.` for `nix-prefetch` it works together with `--pure` and `--pure` also requires to set `-I nixpkgs=.` for the `nix-shell`.
