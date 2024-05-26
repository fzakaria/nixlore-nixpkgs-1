From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stdenv: allow for jobservers across multiple nix builds
Date: Sun, 26 May 2024 16:48:27 +0000
Message-ID: <314888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314888
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Retake of https://github.com/NixOS/nixpkgs/pull/143820 where I unfortunately fucked up trying to debug kernel issues and btrfs.

### Original motivations by @pennae:

`make -jN -lN` in stdenv is a very blunt instrument. it works well when max-jobs=1, but as nix-level paralellism increases it becomes increasingly deficient. starting from a low-load situation we start max-jobs * N compilers, loadavg goes through the roof, the `-lN` load limit kicks in and inhibits new compilers starting until loadavg has fallen below N—at which point all make instances spawn a lot of new compilers and loadavg goes through the roof again. this oscillation leaves the system underutilized in low phases and overcommitted in high phases.

testing the current stdenv against a jobserver with 26 tokens on a 12C/24T machine shows that parallel builds of llvm_{8..11} run about 7% faster (35:52min for stdenv, 33:30min with jobserver), a larger build of llvm{5..13} is about about 11% faster (1:27h for stdenv, 1:17h with jobserver). (<del>removing the `-l` from stdenv also improves utilization but is less efficient. preliminary testing here shows that `-l${1.5 * N}` may be a good alternative to `-lN` as used currently, #141266 could be a good vector to go for that instead of this whole mess.</del> [more testing says that `-l2N` would be a minimum to get better utilization, but so far every `-l` setting we've tried has produced *some* underutilization except excessive large numbers like 6N or higher])

nothing in here should be regarded as a final suggestion in any way, it's more of a "hey look, this might just work". as such it's extremely rough around the edges, eg to use the jobserver the experimenter currently has to bring a `/jobserver` fifo filled with tokens into the nix sandbox:
```sh
nix-build -E 'with import ./. {}; pkgs.callPackage ./pkgs/os-specific/linux/nixos-jobserver {}'
touch /tmp/jobserver
sudo ./result -t 24 -g nixbld /tmp/jobserver&
nix build --extra-sandbox-paths "/jobserver=/tmp/jobserver" #...
```
is this something worth pursuing? a 10% speedup for hydra does seem tempting

todos before this is more generally usable:
 - [x] re-add $NIX_BUILD_CORES support (ioctl on the jobserver fd should do it)
 - [x] maybe port from cuse to fuse to not require root for everything (mmap problems may be solved by reporting jobserver file size as 0 at all times, needs testing)
 - [x] usability of tools (error messages, runtime configuration, etc)
 - [x] add support for other build systems (cargo can honor MAKEFLAGS, maybe others too)
 - [x] nixos module
 - [x] make configurable which env var(s) jscall adds jobserver information to
 - [ ] metrics?
 - [ ] \<your suggestion here\>

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
    - [ ] Build without a job server
    - [ ] Build with a job server
    - [ ] ~Reproducibility of ISO image
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/314888
base-commit: 77347136f61f3bf21bd9e5e20896d561c876f459
