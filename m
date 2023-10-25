From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: breakpad
Date: Wed, 25 Oct 2023 15:02:10 +0000
Message-ID: <263358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263358
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Run `nix shell breakpad` or, if you have fcitx5 on your machine, update your flakes and try rebuilding your system.

### Build log

Build also failed on Hydra: https://hydra.nixos.org/build/239190603
```
       last 10 log lines:
       >                  from /nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include/c++/12.3.0/iostream:39,
       >                  from ./src/google_breakpad/processor/minidump.h:88,
       >                  from ./src/google_breakpad/processor/exploitability.h:44,
       >                  from ./src/processor/exploitability_linux.h:41,
       >                  from src/processor/exploitability_linux.cc:37:
       > /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/stdio.h:183:12: note: in a call to function 'int fclose(FILE*)' declared 'nonnull'
       >   183 | extern int fclose (FILE *__stream) __nonnull ((1));
       >       |            ^~~~~~
       > cc1plus: all warnings being treated as errors
       > make: *** [Makefile:5666: src/processor/exploitability_linux.o] Error 1
       For full logs, run 'nix log /nix/store/6lmz5k9p6pnlg6ksckhwid7x5ylfxiwz-breakpad-unstable-3b3469e.drv'.
```
### Notify maintainers

@berberman

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.8-cachyos, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.19.0pre20231015_ba035e1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1jic9mb65hqhnrdxafl4a6s103r85ya6-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263358
