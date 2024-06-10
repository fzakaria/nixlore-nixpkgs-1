From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.neogit: broken on 24.05
Date: Mon, 10 Jun 2024 16:17:37 +0000
Message-ID: <318845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318845
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The current version of `vimPlugins.neogit` (master@2024-05-16) does not work in combination with the current version of neovim (0.9.5) in 24.05.
`neogit` uses some nvim 0.10 APIs.

See: https://github.com/NeogitOrg/neogit/issues/1312#issuecomment-2122502161

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `neovim` with packages `neogit` and `plenary-nvim`
2. `:Neogit`

### Expected behavior
No errors. Git status is shown (when in a git repository).

### Additional Context
As mentioned in the linked issue: `v0.0.1` works
```nix
  _neogit = pkgs.vimUtils.buildVimPlugin {
    name = "neogit";
    src = pkgs.fetchFromGitHub {
      owner = "NeogitOrg";
      repo = "neogit";
      rev = "v0.0.1"; # neovim 0.9.5 compatible
      hash = "sha256-xncUButV2/FSOPNolbrZuPPSC1FOtgrlZBwzHHPKCTo=";
    };
  };
```
### Notify maintainers

@GaetanLepage
@teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318845
