From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using services.udev.packages incorrectly adds packages to runtime closure.
Date: Sat, 04 May 2024 01:32:24 +0000
Message-ID: <308937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308937
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is part bug and partly just sub-optimal but easy to fix. `udevRulesFor` correctly copies and patches udev rules so they no longer have a runtime dependency on the original package (regardless of using a single or multi-output derivation). If the rules themselves contain nix-store paths, then runtime dependencies are still added as needed.

However `systemd.services.systemd-udevd.restartTriggers` is set to the original packages list causing the full packages contents to be included in the final closure. While only a minor issue, udev rules must be managed by the system NixOS config and cannot be managed by tools like `home-manager` or activated by packages from `nix shell`.  Also, udev rules are often shipped by large applications like `saleae-logic-2` and some android packages; including the entire package just to add much smaller udev rules isn't optimal.

### Improvements
* Add `udev` output to large applications like `saleae-logic-2`.
* Change `systemd.services.systemd-udevd.restartTriggers` to use `udevRulesFor` path and `hwdbBin` (seems like it should be included too).
* discard string context for X-Restart-Triggers #236367

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308937
