From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5: use makeScopeWithSplicing
Date: Mon, 13 Nov 2023 13:08:13 +0000
Message-ID: <266537.c1808134172@nixpkgs.nixlore.dev>
In-Reply-To: <266537@nixpkgs.nixlore.dev>
References: <266537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266537#issuecomment-1808134172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, paste this.  The first derivation builds ([proof from ofborg](https://github.com/NixOS/nixpkgs/pull/265401/checks?check_run_id=18368468301)); the second one won't.

It gets all confused and tries to use `buildPackages.qmake` which tries to run `g++` (no `aarch64-unknown-linux-` prefix).

```bash
# [DONTMERGE] PR to demonstrate qutebrowser cross compile #265401
git fetch https://github.com/NixOS/nixpkgs/ pull/265401/head
git reset --hard FETCH_HEAD

# built successfully by ofborg: https://github.com/NixOS/nixpkgs/pull/265401/checks?check_run_id=18368468301
nix-instantiate . -A pkgsCross.aarch64-multiplatform.python3Packages.pyqt5
# /nix/store/8sf71dnxw3hd04ga6k2vdd3wypgkz24l-python3.11-PyQt5-5.15.9-aarch64-unknown-linux-gnu.drv

# cherry-pick this PR
git cherry-pick 84b8b952085f71c1d3184e99b85806417fbc850f^
git cherry-pick 84b8b952085f71c1d3184e99b85806417fbc850f

nix-instantiate . -A pkgsCross.aarch64-multiplatform.python3Packages.pyqt5
# /nix/store/i4p7k5ika43j615cliq01ggla7dcn2pq-python3.11-PyQt5-5.15.9-aarch64-unknown-linux-gnu.drv

nix-diff \
  /nix/store/i4p7k5ika43j615cliq01ggla7dcn2pq-python3.11-PyQt5-5.15.9-aarch64-unknown-linux-gnu.drv \
  /nix/store/8sf71dnxw3hd04ga6k2vdd3wypgkz24l-python3.11-PyQt5-5.15.9-aarch64-unknown-linux-gnu.drv
```

The `nix-diff` output (green is #265401, red is #265401 plus the two commits from this PR) shows that this PR is somehow influencing which `stdenv` is used by `qmake`, which is totally bizzarre.  Ugh, our python situation is such a tangled mess.  Nothing else was affected; just the *Python* stuff that uses qt5.

![screenshot-20231113-050447](https://github.com/NixOS/nixpkgs/assets/54836058/d41dc25c-57e1-45d4-b9d1-9de3a900178f)
