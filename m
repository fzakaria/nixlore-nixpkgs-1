From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree-sitter: remove C++ support for external scanners
Date: Wed, 11 Jun 2025 13:00:20 +0000
Message-ID: <415851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415851
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tree-sitter has deprecated C++ support for external parsers (https://github.com/tree-sitter/tree-sitter/pull/3602). nvim-treesitter already removed it on `main` as well (https://github.com/nvim-treesitter/nvim-treesitter/commit/a8f5641ab3c8fbdfd1e454821ab34fc7db2c2651).

To reduce build deps / general complexity this would be good to tidy up after the following currently packaged grammars that depend on this have been updated:
- ~~HCL (MichaHoffmann/tree-sitter-hcl/v1.1.0), v1.1.1 was released last week and corrects this. Grammar has also moved to the tree-sitter-grammars org.~~
- Neorg (nvim-neorg/tree-sitter-norg/v0.2.6), still exists in current release.
- ~~Vue (ikatyang/tree-sitter-vue/91fe2754796cd8fba5f229505a23fa08f3546c06), still exists in current release.~~
- YAML (ikatyang/tree-sitter-yaml/0e36bed171768908f331ff7dff9d956bae016efb), still exists in current release.

Originally noted by @nekowinston in https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2104989548

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415851
