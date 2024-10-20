From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.fabric: add pynacl as dependency
Date: Sun, 20 Oct 2024 17:31:45 +0000
Message-ID: <350059.c2425143176@nixpkgs.nixlore.dev>
In-Reply-To: <350059@nixpkgs.nixlore.dev>
References: <350059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350059#issuecomment-2425143176
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 350059`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- azure-cli
- azure-cli.dist

  :white_check_mark: 8 packages built:

- Fabric (python312Packages.fabric)
- linien-gui
- linien-gui.dist
- python311Packages.fabric
- python311Packages.linien-client
- python311Packages.linien-client.dist
- python312Packages.linien-client
- python312Packages.linien-client.dist

---

  `azure-cli` fails with the following. Doesn't seem to be caused by this PR
```
error: builder for '/nix/store/i6h7pjv2a6smaal3ppja1jnzcg1451ya-python3.12-azure-cli-core-2.64.0.drv' failed with exit code 2;
       last 10 log lines:
       >
       > azure/cli/core/tests/test_help_loaders.py:13
       >   /build/azure-cli-2.64.0-src/src/azure-cli-core/azure/cli/core/tests/test_help_loaders.py:13: PytestCollectionWarning: cannot collect test class 'TestCommandLoader' because it has a __init__ constructor (from: azure/cli/core/tests/test_help_loaders.py)
       >     class TestCommandLoader(AzCommandsLoader):
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR azure/cli/core/tests/test_keys.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ================== 2 deselected, 2 warnings, 1 error in 1.98s ==================
       For full logs, run 'nix log /nix/store/i6h7pjv2a6smaal3ppja1jnzcg1451ya-python3.12-azure-cli-core-2.64.0.drv'.
error: 1 dependencies of derivation '/nix/store/2hkyc8vg4dyfnkvawjllyiw1sksm57lm-python3.12-azure-cli-2.64.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ga7pkkj44lx3miljxcmpd9rgg40vgz3z-review-shell.drv' failed to build
```
