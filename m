From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pyvex: build with bitstring 4
Date: Sat, 12 Dec 2026 15:13:34 +0000
Message-ID: <601393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601393
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bitstring 5.0.0 (from #596878) removed `ConstBitStream`, which `pyvex` uses
(`pyvex/lifting/util/lifter_helper.py`). This makes `python3Packages.pyvex`
and `angr` fail the runtime dependency check:
```
Checking runtime dependencies for pyvex-10.0.8-cp312-abi3-linux_x86_64.whl
  - bitstring<5 not satisfied by version 5.0.0
```
Add `bitstring_4` (4.4.0) and build `pyvex` against it until upstream supports
bitstring 5.

The `bitstring_4` definition is the same as the one added in #601051 for
`pyln-proto`, which does not cover `pyvex`. If #601051 is merged first, the
first commit here can be dropped and this rebased on top of master.

Built `python3Packages.pyvex` locally on x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601393
base-commit: ea811e59e6b498ec225a625ab379e19d955adfdc
