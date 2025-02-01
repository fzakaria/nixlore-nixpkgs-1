From: "florianvazelle" <florianvazelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gum: fix cross build
Date: Sat, 01 Feb 2025 12:41:22 +0000
Message-ID: <378534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378534
X-GitHub-Login: florianvazelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :wave: 

I submit a PR because I'm experiencing issue during cross compilation of the `gum` package, from x86_64-linux to aarch64-linux.

From what I understand of https://github.com/NixOS/nixpkgs/issues/308283, we cannot run the binary that we currently building, so I move the condition to avoid running the `postInstall` phase during cross compilation.


## Logs
```
error: builder for '/nix/store/26faz5v7z5xcrnw06vpacdgks3m50dly-gum-aarch64-unknown-linux-gnu-0.15.1.drv' failed with exit code 126;
       last 10 log lines:
       > Building subPackage ./log
       > Building subPackage ./man
       > Building subPackage ./pager
       > Building subPackage ./spin
       > Building subPackage ./style
       > Building subPackage ./table
       > Building subPackage ./version
       > Building subPackage ./write
       > Running phase: installPhase
       > /nix/store/iczl70kzlylwq2p5sx27046rvslcgx9x-stdenv-linux/setup: line 227: /nix/store/k7camhybpxa4y3rm3ckg5ff1vypgh9a7-gum-aarch64-unknown-linux-gnu-0.15.1/bin/gum: cannot execute binary file: Exec format error
       For full logs, run 'nix-store -l /nix/store/26faz5v7z5xcrnw06vpacdgks3m50dly-gum-aarch64-unknown-linux-gnu-0.15.1.drv'.
```

## Things done
- Built on platform(s)
  - [x] x86_64-linux: and cross to aarch64
  - [ ] aarch64-linux
  - [ ]  x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378534
base-commit: b551ebd09997dbd595a1a096aef36f68dd659ce2
