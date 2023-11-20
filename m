From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.torch: broken with config.rocmSupport = true
Date: Mon, 20 Nov 2023 15:16:58 +0000
Message-ID: <268736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268736
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The rocm-related arguments for pytorch are only defined for `torchWithRocm` in `python-packages.nix`. The "generic" `torch` attribute picks wrong arguments when `config.rocmSupport = true` (introduced in https://github.com/NixOS/nixpkgs/pull/267334)

### Steps To Reproduce
Steps to reproduce the behavior:

```bash

❯ nix build --impure --expr 'with import (builtins.getFlake github:NixOS/nixpkgs/master) { config = { rocmSupport = true; }; }; python3Packages.torch'
...

       error: Package ‘magma-2.7.2’ in /nix/store/x2953y73my3ahf3b5g7flscmfvml52kz-source/pkgs/development/libraries/science/math/magma/generic.nix:162 is marked as broken, refusing to evaluate.
...
❯ nix build --impure --expr 'with import (builtins.getFlake github:NixOS/nixpkgs/master) { config = { rocmSupport = true; }; }; python3Packages.torchWithRocm'
...
(successful build)
```


### Notify maintainers

CC @Madouura

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268736
