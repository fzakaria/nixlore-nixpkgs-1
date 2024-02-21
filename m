From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should we enforce `passthru.tests` to be an attrset (and not a list)?
Date: Wed, 21 Feb 2024 21:59:24 +0000
Message-ID: <290492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290492
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

At [current master](https://github.com/NixOS/nixpkgs/commits/c55877fec80f586f8205c98ae3024bcc05e04689):

- There are 19978 evaluable top-level packages:
   ```
   pkgs = import <nixpkgs> {}
   evaluable = pkg: (builtins.tryEval pkg).success
   evaluablePkgs = pkgs.lib.filterAttrs (_name: pkg: evaluable pkg) pkgs
   builtins.length (builtins.attrNames evaluablePkgs)
   ```
- 2144 of these have `passthru.tests`:

   ```
   hasTests = pkg: (pkg.passthru or {}) ? tests
   testedPkgs = pkgs.lib.filterAttrs (_name: pkg: hasTests pkg) evaluablePkgs
   builtins.length (builtins.attrNames testedPkgs)
   ```
- 2138 of these evaluate:

   ```
   testable =  pkg: (builtins.tryEval pkg.passthru.tests).success
   testablePkgs = pkgs.lib.filterAttrs (_name: pkg: testable pkg) testedPkgs
   builtins.length (builtins.attrNames testablePkgs)
   ```
- 2081 of these are attrlists:

   ```
   builtins.length (builtins.attrNames (pkgs.lib.filterAttrs (_name: pkg: builtins.isAttrs pkg.passthru.tests) testablePkgs))
   ```
- 57 (2.7%) of these are lists:

   ```
   builtins.length (builtins.attrNames (pkgs.lib.filterAttrs (_name: pkg: builtins.isList pkg.passthru.tests) testablePkgs))
   ```
The packages where `passthru.tests` is a list:
```json
[
  "betterbird-unwrapped",
  "docker-client",
  "firefox-beta-unwrapped",
  "firefox-devedition-unwrapped",
  "firefox-esr-115-unwrapped",
  "firefox-esr-unwrapped",
  "firefox-unwrapped",
  "floorp-unwrapped",
  "jre17_minimal",
  "jre_minimal",
  "librewolf-unwrapped",
  "linux",
  "linux-libre",
  "linux-rt",
  "linux-rt_5_10",
  "linux-rt_5_15",
  "linux-rt_5_4",
  "linux-rt_6_1",
  "linux-rt_latest",
  "linux_4_19",
  "linux_4_19_hardened",
  "linux_5_10",
  "linux_5_10_hardened",
  "linux_5_15",
  "linux_5_15_hardened",
  "linux_5_4",
  "linux_5_4_hardened",
  "linux_6_1",
  "linux_6_1_hardened",
  "linux_6_5",
  "linux_6_5_hardened",
  "linux_6_6",
  "linux_6_6_hardened",
  "linux_6_7",
  "linux_6_7_hardened",
  "linux_hardened",
  "linux_latest",
  "linux_latest-libre",
  "linux_lqx",
  "linux_rpi0",
  "linux_rpi02w",
  "linux_rpi1",
  "linux_rpi2",
  "linux_rpi3",
  "linux_rpi4",
  "linux_testing",
  "linux_xanmod",
  "linux_xanmod_latest",
  "linux_xanmod_stable",
  "linux_zen",
  "raylib",
  "thunderbird-unwrapped",
  "xulrunner",
  "zfs",
  "zfsStable",
  "zfsUnstable",
  "zfs_2_1"
]
```
Would it be possible to convert these to attrsets, and enforce that `passthru.tests` should be an attrset, for ease of development?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290492
