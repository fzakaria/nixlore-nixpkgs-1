From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "stdenv: log build hooks as they run"
Date: Sun, 10 Mar 2024 01:36:48 +0000
Message-ID: <294625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294625
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#290081

- the hooks are writing to stdout which will break pipelines that use nix-shell as the interpreter
- default logging is very verbose when using nix-shell

reverting for now -- hopefully this change finds its way back soon

@Qyriad @philiptaron @RaitoBezarius

---
GitHub: https://github.com/NixOS/nixpkgs/pull/294625
base-commit: 3ce29d43869824d6621015678858ddc4c45301c9
