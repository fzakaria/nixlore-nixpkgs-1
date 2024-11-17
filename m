From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Sun, 17 Nov 2024 04:50:49 +0000
Message-ID: <327052.c2480925341@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2480925341
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst  I think that `isabelle` and `acl2` failure is illusory. Hate for it to come down to a "works on my machine" but the builds of some of these use an obscene amount of memory and `acl2` in parallel with everything else using nixpkgs-review was getting OOM killed even though I've gotten `acl2` building before.

Rebased against master:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist

  1 package blacklisted:

- nixos-install-tools

  3 packages failed to build:

- acl2
- pony-corral
- ponyc

  90 packages built:

- alive2
- boogie
- circt
- circt.dev
- circt.lib
- dafny
- fstar
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- iprover
- isabelle
- isabelle-components.isabelle-linter
- klee
- libbap
- ocamlPackages.z3
- python311Packages.amaranth
- python311Packages.amaranth-boards
- python311Packages.amaranth-boards.dist
- python311Packages.amaranth-soc
- python311Packages.amaranth-soc.dist
- python311Packages.amaranth.dist
- python311Packages.bap
- python311Packages.bap.dist
- python311Packages.claripy
- python311Packages.claripy.dist
- python311Packages.deal
- python311Packages.deal-solver
- python311Packages.deal-solver.dist
- python311Packages.deal.dist
- python311Packages.icontract
- python311Packages.icontract.dist
- python311Packages.miasm
- python311Packages.miasm.dist
- python311Packages.model-checker
- python311Packages.model-checker.dist
- python311Packages.pylddwrap
- python311Packages.pylddwrap.dist
- python311Packages.z3-solver (python311Packages.z3-solver.dev ,python311Packages.z3-solver.lib ,python311Packages.z3-solver.python)
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.claripy
- python312Packages.claripy.dist
- python312Packages.deal
- python312Packages.deal-solver
- python312Packages.deal-solver.dist
- python312Packages.deal.dist
- python312Packages.icontract
- python312Packages.icontract.dist
- python312Packages.miasm
- python312Packages.miasm.dist
- python312Packages.model-checker
- python312Packages.model-checker.dist
- python312Packages.pylddwrap
- python312Packages.pylddwrap.dist
- python312Packages.z3-solver (python312Packages.z3-solver.dev ,python312Packages.z3-solver.lib ,python312Packages.z3-solver.python)
- sail-riscv-rv32
- sail-riscv-rv64
- sby
- solc
- tlaps
- ugarit
- vampire
- z3
- z3-tptp
- z3.dev
- z3.lib
- z3.python
- z3_4_11
- z3_4_11.dev
- z3_4_11.lib
- z3_4_11.python
- z3_4_12
- z3_4_12.dev
- z3_4_12.lib
- z3_4_12.python
- z3_4_8
- z3_4_8.dev
- z3_4_8.lib
- z3_4_8.python
- z3_4_8_5
- z3_4_8_5.dev
- z3_4_8_5.lib
- z3_4_8_5.python

I've got a PR open to fix `ponyc` that fixes it and `pony-corral` but I need to do some more work on it. So this review would have been all green modulo those.
