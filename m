From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opennox{,-hd,-server}: init at 1.9.0-alpha13
Date: Sun, 03 Nov 2024 17:27:00 +0000
Message-ID: <353088.c2453503822@nixpkgs.nixlore.dev>
In-Reply-To: <353088@nixpkgs.nixlore.dev>
References: <353088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353088#issuecomment-2453503822
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Playing fine with `opennox-hd`, but see build results below. You have to cd to where you have the game files and run it that way. Otherwise you get:
```
┌───────────────────>
│keenan in results/opennox-hd-x86_64-linux/bin🔒 via ❄️  impure (review-shell)
❄️ bsh ›
└─>./opennox-hd
2024/11/03 11:21:57 cannot persist logs: mkdir logs: read-only file system
2024/11/03 11:21:57 [version]: version: v1.9.0-alpha13 (v1.9.0-alpha13)
2024/11/03 11:21:57 [version]: GET https://ghcr.io/token?scope=repository%3Anoxworld-dev%2Fopennox%3Apull
2024/11/03 11:21:57 starting pprof server on "127.0.0.1:6060"
2024/11/03 11:21:57 failed to start pprof: listen tcp 127.0.0.1:6060: bind: address already in use
2024/11/03 11:21:57 [path]: cannot find required data file "gamedata.bin" in "/home/keenan/.cache/nixpkgs-review/pr-353088-1/results/opennox-hd-x86_64-linux/bin"
2024/11/03 11:21:57 [path]: cannot find required data file "gamedata.bin" in "/home/keenan/.cache/nixpkgs-review/pr-353088-1/results/opennox-hd-x86_64-linux/bin"
2024/11/03 11:21:57 [path]: setting data dir to: "/home/keenan/.cache/nixpkgs-review/pr-353088-1/results/opennox-hd-x86_64-linux/bin"
2024/11/03 11:21:57 [config]: file not found, using defaults
2024/11/03 11:21:57 [path]: cannot find required data file "gamedata.bin" in "/home/keenan/.cache/nixpkgs-review/pr-353088-1/results/opennox-hd-x86_64-linux/bin"
2024/11/03 11:21:57 [path]: cannot find required data file "gamedata.bin" in "/home/keenan/.cache/nixpkgs-review/pr-353088-1/results/opennox-hd-x86_64-linux/bin"
2024/11/03 11:21:57 [path]: cannot find Nox data dir
2024/11/03 11:21:57 [config]: writing to "/home/keenan/.cache/nixpkgs-review/pr-353088-1/results/opennox-hd-x86_64-linux/bin/opennox.yml"
2024/11/03 11:21:57 [config]: cannot save file: open /home/keenan/.cache/nixpkgs-review/pr-353088-1/results/opennox-hd-x86_64-linux/bin/opennox.yml: read-only file system
cannot find Nox data dir
```
The flatpak has an error box that the nix one doesn't, at least from the command line (didn't test desktop file):

![Screenshot_20241103_112318](https://github.com/user-attachments/assets/bb8566fc-1e15-4e97-851d-8381551a231d)

Otherwise, exact same behavior as the flatpak version, so it looks good.

Build error:
```
error: builder for '/nix/store/dzgx4k9b5bvp10p724vb4k6r87fwk4al-opennox-engine-1.9.0-alpha13.drv' failed with exit code 1;
       last 25 log lines:
       > client__network__cdecode.c:2068:39: warning: comparison between pointer and integer
       >  2068 |                 if ((unsigned int)v15 >= end) {
       >       |                                       ^~
       > client__network__cdecode.c:2077:47: warning: comparison between pointer and integer
       >  2077 |                         if ((unsigned int)v15 >= end) {
       >       |                                               ^~
       > # github.com/noxworld-dev/opennox/v1/legacy
       > client__shell__inputcfg__inputcfg.c: In function 'sub_4CBF60':
       > client__shell__inputcfg__inputcfg.c:99:35: warning: comparison of distinct pointer types lacks a cast
       >    99 |                 if ((uint32_t*)a3 == nox_xxx_wndGetChildByID_46B0C0(*(uint32_t**)&dword_5d4594_1522604, 921) ||
       >       |                                   ^~
       > client__shell__inputcfg__inputcfg.c:100:39: warning: comparison of distinct pointer types lacks a cast
       >   100 |                         (uint32_t*)a3 == nox_xxx_wndGetChildByID_46B0C0(*(uint32_t**)&dword_5d4594_1522604, 922)) {
       >       |                                       ^~
       > # github.com/noxworld-dev/opennox/v1/legacy
       > server__system__server.c: In function 'sub_4DBA30':
       > server__system__server.c:406:49: warning: comparison between pointer and integer
       >   406 |                                         if (obj != v3) {
       >       |                                                 ^~
       > server__system__server.c:415:62: warning: comparison between pointer and integer
       >   415 |                                                 } while (obj != v3);
       >       |                                                              ^~
       > buildPhase completed in 1 minutes 30 seconds
       > Running phase: installPhase
       > mv: '/nix/store/093r57c4lrz05l4cz6hwn5jw9n5vx3p2-opennox-engine-1.9.0-alpha13/bin/opennox' and '/nix/store/093r57c4lrz05l4cz6hwn5jw9n5vx3p2-opennox-engine-1.9.0-alpha13/bin/opennox' are the same file
       For full logs, run 'nix log /nix/store/dzgx4k9b5bvp10p724vb4k6r87fwk4al-opennox-engine-1.9.0-alpha13.drv'.
error: 1 dependencies of derivation '/nix/store/kjnz6riyl8j9azfa5f2d679sy8j97yq7-review-shell.drv' failed to build
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- opennox

  :white_check_mark: 2 packages built:

- opennox-hd
- opennox-server
