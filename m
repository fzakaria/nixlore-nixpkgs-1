From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stockfish: 17 -> 17.1 by adding updateScript
Date: Tue, 27 May 2025 11:09:42 +0000
Message-ID: <409849.c2912119388@nixpkgs.nixlore.dev>
In-Reply-To: <409849@nixpkgs.nixlore.dev>
References: <409849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409849#issuecomment-2912119388
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback and sharing the overlay! I'm genuinely surprised by the performance uplift using SIMD on Ryzen. :open_mouth: 

Regarding this PR, I've primarily focused on the updater logic. For your convenience, here are the steps I used for testing:

```bash
cd nixpkgs
gh pr checkout 409849 --repo 'NixOS/nixpkgs'
git checkout 32b302b7cc43c23c8d414a59552061a018aba7e8
git switch -c updater-test-stockfish
nix-shell --pure maintainers/scripts/update.nix --argstr package stockfish
git diff
```

The outputs should be same as https://github.com/NixOS/nixpkgs/pull/409849/commits/41e85ee7c1a81da0d68cf11df2710e1a1f9310af

```console
> nix-shell --pure maintainers/scripts/update.nix --argstr package stockfish
these 2 derivations will be built:
  /nix/store/305nkcmqbfgdf4r9mkxqpkxfqa6w28f0-stockfish-nnue-updater.drv
  /nix/store/5zwjdimazcapnc6y9y59kdsqrhw9rg25-packages.json.drv
these 3 paths will be fetched (0.33 MiB download, 1.70 MiB unpacked):
  /nix/store/dxar61b2ig87cfdvsylfcnyz6ajls91v-nix-2.28.3-dev
  /nix/store/cmdzvw78h67mhc3zj234v7rvpr4cw81l-nix-update-1.11.0
  /nix/store/k1klg3v5sa4v5jdhz80d71pbpljwkd9s-nixpkgs-review-3.3.0
copying path '/nix/store/dxar61b2ig87cfdvsylfcnyz6ajls91v-nix-2.28.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k1klg3v5sa4v5jdhz80d71pbpljwkd9s-nixpkgs-review-3.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cmdzvw78h67mhc3zj234v7rvpr4cw81l-nix-update-1.11.0' from 'https://cache.nixos.org'...
building '/nix/store/305nkcmqbfgdf4r9mkxqpkxfqa6w28f0-stockfish-nnue-updater.drv'...
building '/nix/store/5zwjdimazcapnc6y9y59kdsqrhw9rg25-packages.json.drv'...

Going to be running update for following packages:
 - stockfish-17

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - stockfish-17: UPDATING ...
 - stockfish-17: DONE.

Packages updated!
```
