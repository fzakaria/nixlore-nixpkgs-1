From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] copilot-language-server: fix dynamically linked error in copilot-language-server derivation
Date: Fri, 21 Mar 2025 07:57:07 +0000
Message-ID: <391748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the "dynamically linked executable" error by using `autoPatchelfHook`

Remaining Issue: The binary still fails with a Node.js `pkg` error (`SyntaxError: Invalid or unexpected token`). This appears to be a problem with the prebuilt binary expecting a traditional FHS structure, which may require additional work (e.g., `buildFHSUserEnv`).

Testing Steps:
nix-build -A copilot-language-server
./result/bin/copilot-language-server --version  # Still errors, but no "dynamically linked" issue.

Closes #391730 (partially)
Maintainers: @arunoruto @wattmto

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391748
base-commit: e365012c4fbff3810bb082e7230b3defd42669fe
