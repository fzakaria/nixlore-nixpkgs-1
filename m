From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate various Python packages pinned to pre-2020 unstable commits
Date: Sun, 25 May 2025 16:15:42 +0000
Message-ID: <410837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410837
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages are pinned to unstable commits dating back to before the year 2020. 

There are multiple possible outcomes for these packages:

- We might have missed newer releases, because of failing automated updates
  - Unpin the package and update to the latest version
- The project might be dead and needs removal from nixpkgs
  - Check for reverse-dependencies, and if there are any ask for guidance
  - If we are talking about a leaf package, remove the package and its references in `pkgs/top-level/python-packages.nix`. Then add a throw in `pkgs/top-level/python-aliases.nix`.
- Everything is fine as is, the project is complete and still in use

## Packages

### 2013
- [x] pkgs/development/python-modules/pyfantom/default.nix #410839

### 2016

- [x] pkgs/development/python-modules/cashaddress/default.nix #410853

### 2017

- [x] pkgs/development/python-modules/bunch/default.nix  #410862
- [x] ~~pkgs/development/python-modules/gps3/default.nix~~ waiting for ownership transfer https://github.com/wadda/gps3/issues/30
- [ ] pkgs/development/python-modules/pyschemes/default.nix
- [x] pkgs/development/python-modules/testing-postgresql/default.nix https://github.com/NixOS/nixpkgs/pull/410930

### 2018

- [ ] pkgs/development/python-modules/dpcontracts/default.nix
- [x] pkgs/development/python-modules/flask-silk/default.nix https://github.com/NixOS/nixpkgs/pull/410929
- [x] pkgs/development/python-modules/mutag/default.nix #410927
- [x] pkgs/development/python-modules/random-user-agent/default.nix https://github.com/NixOS/nixpkgs/pull/452990
- [x] pkgs/development/python-modules/python-unshare/default.nix https://github.com/NixOS/nixpkgs/pull/410926
- [ ] pkgs/development/python-modules/xlwt/default.nix

### 2019

- [x] ~~pkgs/development/python-modules/pydes/default.nix~~ (used by `ytmdl`)
- [x] pkgs/development/python-modules/kinparse/default.nix #410868
- [x] pkgs/development/python-modules/ptable/default.nix https://github.com/NixOS/nixpkgs/pull/410898
- [x] pkgs/development/python-modules/percol/default.nix https://github.com/NixOS/nixpkgs/pull/411544
- [x] pkgs/development/python-modules/kivy-garden-modernmenu/default.nix #410904
- [x] pkgs/development/python-modules/pytricia/default.nix https://github.com/NixOS/nixpkgs/pull/410910
- [x] pkgs/development/python-modules/sphinx-version-warning/default.nix
  - [x] blocked on https://github.com/HypothesisWorks/hypothesis/issues/4347
  - [x] fixed in https://github.com/NixOS/nixpkgs/commit/52e838dce0f35bd1d29581e10fcac148800fe0fd
- [x] pkgs/development/python-modules/contexttimer/default.nix https://github.com/NixOS/nixpkgs/pull/410914

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410837
