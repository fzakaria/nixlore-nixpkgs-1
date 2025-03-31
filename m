From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins: transitive dependencies are not added in the check environment
Date: Mon, 31 Mar 2025 14:31:29 +0000
Message-ID: <394939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394939
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If plugin `A` depends on plugin `a`, and plugin `B` depends on plugin `A`, then `B`'s `checkPhase` will probably fail as `a` will be missing from the environment.

It can be fixed by manually adding `a` to `B`'s `checkInputs`, but this is not idea.
This does not affect plugins strictly required for the `checkPhase`. Hence, if `C` (depending on `c`) is added to `B`'s `checkInputs`, `c` will properly be added to the environment.

Example: https://github.com/NixOS/nixpkgs/pull/394884

cc @NixOS/neovim

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394939
