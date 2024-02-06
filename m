From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Tue, 06 Feb 2024 01:26:51 +0000
Message-ID: <272029.c1928608297@nixpkgs.nixlore.dev>
In-Reply-To: <272029@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#issuecomment-1928608297
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :wave:,

This changeset, and specifically 8a5f6594daa32af3686d13eb2efa5092598f9bbe was bisected as a regression that prevents kernel patches to be conditionally applied depending on `config.boot.kernelPackages.kernel.version` in a NixOS configuration.

Minified reproduction (excuse the meaninglessness of the actual configured system):
```nix
# configuration.nix
{ config, lib, ... }:

let
  patch = {
    patch = ""; # this can be ignored, it's an eval-time failure
  };
  selectPatch = kernel:
    let
      atLeast = lib.versionAtLeast kernel.version;
    in

    if atLeast "0.0" then # value can be ignored here
      patch
    else
      patch
  ;
in
{
  boot.kernelPatches = [
    (selectPatch config.boot.kernelPackages.kernel)
  ];

  # This can be ignored
  fileSystems = { "/" = { device = "/dev/null"; }; };
  boot.loader.grub.enable = false;
}
```
The root cause of the issue comes from `withRust` being used in the `kernel`'s `config` attribute, and `withRust` depending on the *parsed* final configuration, which in turn, depends on the patches and the fact they can add to the kernel configuration.

Since `config.boot.kernelPackages.kernel` now depends on `configfile` being parsed, which depends on `config.boot.kernelPatches`, we get a loop.

* * *

I don't have any suggestion at the time being. I haven't had the energy to deeply think about the possible solutions. Though I thought I should report the issue.

(I've just now checked staging and master, still fails the same.)

* * *

Bisect log
```
~/.../nixpkgs $ git bisect log
git bisect start
# status: waiting for both good and bad commits
# bad: [e92b6015881907e698782c77641aa49298330223] Merge pull request #285831 from r-ryantm/auto-update/python311Packages.qdrant-client
git bisect bad e92b6015881907e698782c77641aa49298330223
# status: waiting for good commit(s), bad commit known
# good: [bd645e8668ec6612439a9ee7e71f7eac4099d4f6] Merge pull request #278149 from r-ryantm/auto-update/mimir
git bisect good bd645e8668ec6612439a9ee7e71f7eac4099d4f6
# good: [bbd92ae0479d169c7917a92e482d598e6ea6091d] Merge pull request #280561 from RaitoBezarius/fix-listmonk-module
git bisect good bbd92ae0479d169c7917a92e482d598e6ea6091d
# good: [39a2e0bb0390869e981586d53a2a97bf9673713b] Merge pull request #283396 from newAM/clevis-clarify
git bisect good 39a2e0bb0390869e981586d53a2a97bf9673713b
# bad: [8ac7d981cafdc7c598727d591afab07388bf76f4] Merge pull request #281426 from SuperSandro2000/celeray-xdist
git bisect bad 8ac7d981cafdc7c598727d591afab07388bf76f4
# bad: [c61980d92bbde58bdbe10a4753c208114c33d1f7] coqPackages.flocq: 4.1.3 -> 4.1.4
git bisect bad c61980d92bbde58bdbe10a4753c208114c33d1f7
# bad: [359064396f556da8552ce3437668bd6b732894d5] vimPlugins.haskell-scope-highlighting-nvim: init at 2023-04-29
git bisect bad 359064396f556da8552ce3437668bd6b732894d5
# bad: [35f426a31bd783bfb5a66a5e129d472344db118b] Merge staging-next into staging
git bisect bad 35f426a31bd783bfb5a66a5e129d472344db118b
# good: [43d0e3ff336309ccc7d6f8eac0b5e4c5b885b78b] Merge pull request #253133 from jiegec/libunwind
git bisect good 43d0e3ff336309ccc7d6f8eac0b5e4c5b885b78b
# bad: [57a3e97b68a5b1de6e975023866c988ce8a3466f] Merge pull request #280144 from mweinelt/jinja-3.1.3
git bisect bad 57a3e97b68a5b1de6e975023866c988ce8a3466f
# good: [f1c4794baf431288cc065adfee3dde047d3a005f] Merge pull request #276595 from r-ryantm/auto-update/vim
git bisect good f1c4794baf431288cc065adfee3dde047d3a005f
# good: [d6760d87988a9874f9877e00ecae0078cc217810] Merge pull request #277321 from atorres1985-contrib/bluez_staging
git bisect good d6760d87988a9874f9877e00ecae0078cc217810
# bad: [32ccbe0927fc910f8fa3541f27f1aeb0effd8fbd] Merge pull request #272029 from blitz/rust-for-linux
git bisect bad 32ccbe0927fc910f8fa3541f27f1aeb0effd8fbd
# good: [243e5f6f58048a2f99d1311166c608ebaf46479f] Merge pull request #280724 from K900/kf5-5.114
git bisect good 243e5f6f58048a2f99d1311166c608ebaf46479f
# bad: [5fca7feab9b1811348b6bb86fc0bbfa86a3acfea] rust-out-of-tree-module: init
git bisect bad 5fca7feab9b1811348b6bb86fc0bbfa86a3acfea
# bad: [8a5f6594daa32af3686d13eb2efa5092598f9bbe] linux_latest: optionally build Linux 6.7 and onwards with rust support
git bisect bad 8a5f6594daa32af3686d13eb2efa5092598f9bbe
# first bad commit: [8a5f6594daa32af3686d13eb2efa5092598f9bbe] linux_latest: optionally build Linux 6.7 and onwards with rust support
```
