From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] piper-tts, piper-phonemize: 2023.11.6-1 -> 2023.11.14-2
Date: Tue, 14 Nov 2023 21:07:49 +0000
Message-ID: <267529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267529
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
```
❯ time echo "The world has changed in the 23 years since the Chaos Computer Club stepped forward to keep an eye on the impact of technological advances on people and society. Technology and electronic communication are a driving force in companies, government, and entertainment and enable a lot of new developments in the first place." | ./result/bin/piper --model ./en_GB-semaine-medium.onnx
Playing raw data 'stdin' : Signed 16 bit Little Endian, Rate 22050 Hz, Mono
[2023-11-14 22:06:37.940] [piper] [info] Loaded voice in 0.152854908 second(s)
[2023-11-14 22:06:37.941] [piper] [info] Initialized piper
[2023-11-14 22:06:37.941] [piper] [info] Output directory: /home/hexa/git/nixos/master/.
/home/hexa/git/nixos/master/./1699995997941568252.wav
[2023-11-14 22:06:38.569] [piper] [info] Real-time factor: 0.03411016564639729 (infer=0.621748652 sec, audio=18.227664399092973 sec)
[2023-11-14 22:06:38.569] [piper] [info] Terminated piper
echo   0.00s user 0.00s system 35% cpu 0.001 total
./result/bin/piper --model ./en_GB-semaine-medium.onnx  5.94s user 0.48s system 795% cpu 0.806 total
```
Real time factor of 0.034 is really amazing :partying_face:

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267529
base-commit: 5158ac52bc48246ee911b427bbea00f0e7ad5ed2
