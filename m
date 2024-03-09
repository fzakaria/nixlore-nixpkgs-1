From: "moekhalil" <moekhalil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-cloud-sdk: 452.0.1 -> 467.0.0
Date: Sat, 09 Mar 2024 08:10:12 +0000
Message-ID: <294450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294450
X-GitHub-Login: moekhalil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the google-cloud-sdk nixpkg from version 452.0.1 to 467.0.0 Google released google-cloud-sdk version 467.0.0 on March-05-2024

## Description of changes

### _Pull nixpkgs, and update google-cloud-sdk nixpkg_
| Action                                    | Command                                       |
| ----------------------------------------- | --------------------------------------------- |
| Pulled latest `nixpkgs:master` branch      | `cd src/nixpkgs; git pull` |
| Created a new branch                              | `git co -b google-cloud-sdk_update-nixpkg`    |
| Entered the package's directory              | `cd pkgs/tools/admin/google-cloud-sdk/`       |
| Set env variable required for update.sh   | `export UPDATE_NIX_OLD_VERSION=452.0.1`       |
| Ran the update scripts                             | `./update.sh`  |
---
### _Preliminary checks_
After running update script, I checked `components.json` for new version number `tail components.json` and **_ensured that the only 2 files that should've been updated have been update, and nothing else._**
```zsh
>> $ tail components.json -n2
  "version": "467.0.0"
}

>> $ git status
  On branch google-cloud-sdk_update-nixpkg
  Changes not staged for commit:                                                                            
      modified:   components.json
      modified:   data.nix
```
---
### _Push, build, and test_
1. Committed changes to local branch, using [contribution guidelines commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) (thanks @leona-ya!)

2. I locally built the updated package using the **nixpkgs-review** pkg:
`nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
 **_(Not sure if this test was required for me to run, or it is for the approver of this PR, but for testing, I did it anyway.)_**

3. I tested that the built binaries worked and report back the expected updated version number:
```zsh
# didn't actually run this cd, as nixpkg-review package script placed me in this dir after building
>> $ cd ~/.cache/nixpkgs-review/rev-04e6aee11d477e9485f37ee90a91410273f34eec/ 

# testing to ensure that the google-cloud-sdk works and is updated to the correct version
>> $ ./results/google-cloud-sdk/bin/gcloud --version
Google Cloud SDK 467.0.0
bq 2.0.101
bundled-python3-unix 3.11.8
core 2024.02.29
gcloud-crc32c 1.0.0
gsutil 5.27

# testing to ensure that the google-cloud-sdk-gce works and is updated to the correct version
>> $ ./results/google-cloud-sdk-gce/bin/gcloud --version
Google Cloud SDK 467.0.0
bq 2.0.101
bundled-python3-unix 3.11.8
core 2024.02.29
gcloud-crc32c 1.0.0
gsutil 5.27
```
4. Finally, I pushed the branch to my local fork and created this pull request on GitHub.
---
**Final notes**: In hopes of getting this PR merged soon, I am closing PR #291903 and am creating this pull request instead for two reasons:
_a) Google has updated this package to a newer version, as reflected in this PR_, and
_b) To better adhere to this repo's commit conventions_ (as referred to by @leona-ya in #[291903](https://github.com/NixOS/nixpkgs/pull/291903#issuecomment-1967470714))

---
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/294450
base-commit: 0e7f98a5f30166cbed344569426850b21e4091d4
