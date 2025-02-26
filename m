From: "KireinaHoro" <KireinaHoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: verilator: 'zlib.h' file not found
Date: Wed, 26 Feb 2025 09:59:16 +0000
Message-ID: <385213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385213
X-GitHub-Login: KireinaHoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Verilator seems to be missing a dependency of `zlib`.  Build fails with:
```console
$ verilator --cc --exe --build -j 0 -Wall --trace-fst sim_main.cpp our.v

[...]
In file included from /nix/store/f1fhxckvldmvakd9j47gw9qi3pnz5cfj-verilator-5.028/share/verilator/include/verilated_fst_c.cpp:37:
In file included from /nix/store/f1fhxckvldmvakd9j47gw9qi3pnz5cfj-verilator-5.028/share/verilator/include/gtkwave/fstapi.c:46:
/nix/store/f1fhxckvldmvakd9j47gw9qi3pnz5cfj-verilator-5.028/share/verilator/include/gtkwave/fstapi.h:36:10: fatal error: 'zlib.h' file not found
   36 | #include <zlib.h>
      |          ^~~~~~~~
1 error generated.
make: *** [verilated_fst_c.o] Error 1
make: *** Waiting for unfinished jobs....
%Error: make -C obj_dir -f Vour.mk -j 8 exited with 2
%Error: Command Failed /nix/store/f1fhxckvldmvakd9j47gw9qi3pnz5cfj-verilator-5.028/share/verilator/bin/verilator_bin --cc --exe --build -j 0 -Wall --trace-fst sim_main.cpp our.v
```
I tried to add `zlib.dev` to the list of packages to install -- this didn't work and also shouldn't have worked IMO, since the zlib dependency should be included in the verilator package definition.

### Steps to reproduce

I installed Verilator and clang through home-manager with nix-darwin:
```nix
  home-manager.users."jsteward" = {
    home = {
      packages = with pkgs; [
        verilator clang zlib.dev
      ];
    };
```
Verilator fails on the [simplest example](https://verilator.org/guide/latest/example_cc.html#example-c-execution) posted on their website, when `--trace-fst` is enabled.
```bash
mkdir test_our
cd test_our

cat >our.v <<'EOF'
  module our;
     initial begin $display("Hello World"); $finish; end
  endmodule
EOF

cat >sim_main.cpp <<'EOF'
  #include "Vour.h"
  #include "verilated.h"
  int main(int argc, char** argv) {
      VerilatedContext* contextp = new VerilatedContext;
      contextp->commandArgs(argc, argv);
      Vour* top = new Vour{contextp};
      while (!contextp->gotFinish()) { top->eval(); }
      delete top;
      delete contextp;
      return 0;
  }
EOF

verilator --cc --exe --build -j 0 -Wall --trace-fst sim_main.cpp our.v
```
### Expected behaviour

The example C++ execution should work.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
/nix/store/yagr58hrskzi3xy41pk4ssnn6b0d1w6b-stdenv-darwin/setup: Zeile 277: sopsImportKeysHook: Kommando nicht gefunden.
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/vdyq3cl640n39sclkc8br4xgd09fdj2w-source`
$ nix flake metadata

[...]
├───home-manager: github:nix-community/home-manager/74f0a8546e3f2458c870cf90fc4b38ac1f498b17?narHash=sha256-Dd/GhJ9qKmUwuhgt/PAROG8J6YdU2ZjtJI9SQX5sVQI%3D (2025-02-25 14:39:21)
│   └───nixpkgs follows input 'nixpkgs'
├───nix-darwin: github:LnL7/nix-darwin/42be12b510253d750138ec90c66decc282298b44?narHash=sha256-/tI1vFJ7/dXJqUmI%2Bs0EV1F0DPe6dZvT444mrLUkrlU%3D (2025-02-25 03:06:11)
│   └───nixpkgs follows input 'nixpkgs'
├───nixpkgs: github:NixOS/nixpkgs/5135c59491985879812717f4c9fea69604e7f26f?narHash=sha256-Vr3Qi346M%2B8CjedtbyUevIGDZW8LcA1fTG0ugPY/Hic%3D (2025-02-26 09:09:39)

```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@thoughtpolice
@amiloradovsky
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385213
