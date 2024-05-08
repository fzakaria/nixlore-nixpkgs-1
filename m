From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lix: init at 2.90-beta.1
Date: Wed, 08 May 2024 20:09:15 +0000
Message-ID: <310194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310194
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

[Lix](https://lix.systems) is a fork of CppNix, the original Nix implementation. It behaves like `nixVersions.*` in terms of packaging with a big difference: it uses Meson for its build system.

Therefore, it is not possible to share the packaging trees.

The rest is pretty mundane:

- Lix will passthru all the time to the `nixosTests.misc` to smoke test any critical regressions as a last line after all our regression battery on the Lix project side.
- Cross compilation has been extensively tested.
- Static compilation is known to fail on a test.

Internal API documentation is out of scope for this PR.

## Things done

- [x] Use RFC formatter on expressions
- [x] Unit tests are run
- [x] Functional tests are run
- Built on platform(s)
  - [x] x86_64-linux
      - [x] `.doc` verified
      - [x] `.debug` verified
      - [x] `.dev` verified
  - [x] aarch64-linux
  - [x] cross compilation to `aarch64-linux` from `x86_64-linux`
  - [x] cross compilation to `riscv64-linux` from `x86_64-linux`
  - [x] cross compilation to `armv7l-linux` from `x86_64-linux`
  - [x] static compilation for `x86_64-linux`: :red_circle: -- this doesn't work: https://0x0.st/XKiG.txt -- marked broken, tracked under https://git.lix.systems/lix-project/lix/issues/306
  - [x] aarch64-darwin
  - [x] x86_64-darwin
  - [x] cross compilation `aarch64-linux` from `aarch64-darwin`: :red_circle:  -- this doesn't work: https://0x0.st/XK-A.txt, tracked under https://git.lix.systems/lix-project/lix/issues/307
- Closure size / reference review, tracked under https://git.lix.systems/lix-project/lix/issues/308
   - [x] Darwin:
     - [x] `aarch64-darwin`: `/nix/store/rb4s95dpl9s33zax58jp15dgg06a0m6h-lix-2.90-beta.1                        	 14.6M` (+1MB with Nix!)
     - [x] `x86_64-darwin`: `/nix/store/awcgvimn965qz3qyiqrxpd0cfi381fhl-lix-2.90-beta.1                        	 14.9M` (+0.7MB with Nix!)
   - [x] Linux:
       - [x] `x86_64-linux`: `/nix/store/23paa6b9ijxq6lwxl5ad0bmly01rrj52-lix-2.90-beta.1                                	 18.7M` (+7MB with Nix)
       - [x] `aarch64-linux`: `/nix/store/w4i6zfqh3i7kavn2hr4gyk645hbvfxz3-lix-2.90-beta.1                                 	 18.4M` (+8MB with Nix)
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
       - [x] Ran `nixosTests.misc`
       - [x] Ran `nixosTests.installer.simple` with it: https://0x0.st/XK-f.txt
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/310194
base-commit: 1fe3f4fb05fbec11fbb1ce723fdec997dcb0bfc1
