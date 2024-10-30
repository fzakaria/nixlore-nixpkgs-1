From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Wed, 30 Oct 2024 04:40:45 +0000
Message-ID: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces automatic Lua module discovery and enhances the existing Lua module checking mechanism by enabling support for multi-module checks within Vim plugins. These changes improve the flexibility and usability of the module validation process for plugin maintainers, helping catch errors and confirm module integrity more effectively.

TODO:
- [x] Parse failures to identify real issues / broken plugins
- [X] Skip plugins with lua modules that can't be required
~- [ ] Cleanup redundant setting in overrides.nix~

### Key Changes

-    #### Automatic Module Discovery:
        If no specific modules are defined in nvimRequireCheck, the script now automatically searches the plugin source for conventional Lua module paths (e.g., lua/name/init.lua or standalone name.lua files).
        This ensures that module checking can occur even if a module list isn’t pre-populated, reducing the need for manual configuration.
```nix
  telescope-nvim = super.telescope-nvim.overrideAttrs {
    dependencies = with self; [ plenary-nvim ];
  };
```
```bash
vimplugin-lua5.1-telescope.nvim-scm> ======================================================
vimplugin-lua5.1-telescope.nvim-scm> Require check succeeded for the following modules:
vimplugin-lua5.1-telescope.nvim-scm>   - telescope/_extensions
vimplugin-lua5.1-telescope.nvim-scm> Stopped after first success in auto-discovery mode.
vimplugin-lua5.1-telescope.nvim-scm> Require check failed for the following modules:
vimplugin-lua5.1-telescope.nvim-scm>   - finders
vimplugin-lua5.1-telescope.nvim-scm>   - entry_manager
vimplugin-lua5.1-telescope.nvim-scm>   - __diagnostics
vimplugin-lua5.1-telescope.nvim-scm>   - linked_list_spec
vimplugin-lua5.1-telescope.nvim-scm>   - __git
vimplugin-lua5.1-telescope.nvim-scm>   - find_files_spec
vimplugin-lua5.1-telescope.nvim-scm> ======================================================
```
-    #### Multi-Module Checking with Configurable Success Logic:
        When nvimRequireCheck is pre-populated, the script now runs checks on all listed modules, providing comprehensive feedback on each module's status.
        In the discovery mode (when nvimRequireCheck starts empty), the script will stop after the first successful check, streamlining the process by stopping early when at least one valid module is confirmed.
```nix
    nvimRequireCheck = [
      "advanced_git_search.utils"
      "advanced_git_search.fzf"
    ];
```
```bash
vimplugin-advanced-git-search.nvim> ======================================================
vimplugin-advanced-git-search.nvim> Require check succeeded for the following modules:
vimplugin-advanced-git-search.nvim>   - advanced_git_search.utils
vimplugin-advanced-git-search.nvim>   - advanced_git_search.fzf
vimplugin-advanced-git-search.nvim> All manually provided modules were checked.
vimplugin-advanced-git-search.nvim> ======================================================
```
-    #### Improved Output Formatting:
        Summaries now use structured, indented bullet points, making the output more organized and easy to interpret.

### Drawbacks

-    #### Potential for Slower Execution:
        If nvimRequireCheck is populated with many modules or if the automatic discovery mode finds a large number of potential modules, this can increase script execution time. The additional checks may slow down validation slightly, especially if running in a CI environment with many modules.

-    #### Overhead in Failure Cases:
        If a plugin has many invalid or incomplete module paths, the script will attempt to check each one, potentially resulting in a lengthy list of failures before finding a valid module. This might require further optimization or fallback handling in future updates.

-    #### Edge Cases with Non-Standard File Structures:
        The automatic discovery relies on conventional file structures (lua/name/init.lua or name.lua). Plugins that don’t follow these conventions may not have all relevant modules discovered, and maintainers might need to still specify nvimRequireCheck manually for non-standard cases.

----------------------------
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352277
base-commit: df7560310e5d8061eab6d4ba4b724f230fedd454
