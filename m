From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.torch: package NNPACK separately
Date: Sun, 11 Feb 2024 21:26:38 +0000
Message-ID: <288140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288140
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Torch needs to be rid of `fetchSubmodules = true` (they prevent dependency injection; https://github.com/NixOS/nixpkgs/pull/239291, https://github.com/NixOS/nixpkgs/pull/277789, https://github.com/NixOS/nixpkgs/issues/276585), but in particular in https://github.com/NixOS/nixpkgs/pull/285249 we encountered the need to patch and configure NNPACK (unconditionally downloads dependencies from the internet without any error handling, fails configuration phase by running python with an invalid PYTHONPATH). Doing so inside the torch derivation would be cumbersome and doesn't scale (many more git-submodule time bombs). We should handle NNPACK once, without adding complexity to the torch expression. We should also ensure we can pass `cmakeFlags` to torch (currently obstructed by the `setup.py` wrapper)

## References

https://github.com/NixOS/nixpkgs/issues/239211


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288140
