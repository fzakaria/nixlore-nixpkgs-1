From: "pierrot-lc" <pierrot-lc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing lua dependency of the LuaSnip nvim plugin
Date: Tue, 23 Apr 2024 20:08:30 +0000
Message-ID: <306367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306367
X-GitHub-Login: pierrot-lc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed `vimPlugins.luasnip`. When running `:checkhealth`, luasnip says that the dependency `jsregexp` is not found.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install neovim with the plugin `vimPlugins.luasnip`
2. Run `:checkhealth` command

For example, using home-manager:
```nix
{
  programs.neovim = {
    enable = true;
    plugins = [ pkgs.vimPlugins.luasnip ];
  };
}
```
### Expected behavior
When installing the plugin, the lua package of the plugin is used instead (see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/neovim/build-neovim-plugin.nix)). That [`luasnip` package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/lua-modules/generated-packages.nix#L2362) should come with `jsregexp` as described in its nix expression.

### Screenshots

![Screenshot from 2024-04-23 21-51-56](https://github.com/NixOS/nixpkgs/assets/25549037/1b371556-667e-4f81-a862-ba9303e3fd59)

### Additional context
I noticed that the lua `jsregexp` package is indeed built by nix, along with the lua `luasnip` package. So the error may come from the package not being added to the neovim lua runtime path.

The error disappear when adding `jsregexp` in `extraLuaPackages` like so:
```nix
{
  programs.neovim = {
    enable = true;
    plugins = [ pkgs.vimPlugins.luasnip ];
    extraLuaPackages = ps: [ ps.jsregexp ];
  };
}
```
I managed to reproduce the error using kickstart-nvim.nix and nixvim as well.

### Notify maintainers

@teto @GaetanLepage @mrcjkb

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240419.5c24cf2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/v4pcs3nzx54m5bmxd39win0rgl2d2hbx-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306367
