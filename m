From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.neovim.withRuby` is ignored
Date: Mon, 28 Oct 2024 08:42:53 +0000
Message-ID: <351839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351839
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hi,
I would like not to install ruby dependencies when using `neovim`:
```nix
  programs = {
    nano.enable = false;
    neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      withRuby = false;
      withPython3 = false;
      configure = {
        customRC = ''
          lua <<EOF
          vim.cmd.colorscheme("vim")

          -- Use true colors
          vim.opt.termguicolors = true

          -- Show line number
          vim.opt.number = true
          vim.opt.relativenumber = false

          -- Highlight current line
          vim.opt.cursorline = true

          -- Search/Replace
          vim.opt.ignorecase = true
          vim.opt.smartcase = true
          EOF
        '';
      };
    };
  };
```
But it is installed anyway:
```console
$ nix path-info -r /run/current-system | grep ruby
/nix/store/3f0km601raxi1vms013ahxnn0v92qn74-ruby-3.3.5
/nix/store/2m0pd8ndgyx0bhwv572i0lg7ims9fsvk-ruby3.3-msgpack-1.7.2
/nix/store/v9gay86lsxf0rpsh1rcwjbdy8dv572cg-ruby3.3-multi_json-1.15.0
/nix/store/1zrbzkix5zpyfvi78zd4kjskbgfmfahc-ruby3.3-neovim-0.10.0
/nix/store/q6r58zghqxdj9j006lrjahp383vh5a34-neovim-ruby-env

$ nix why-depends /run/current-system /nix/store/q6r58zghqxdj9j006lrjahp383vh5a34-neovim-ruby-env
/nix/store/4r0p459078mm2az3gy153kw2aszs8j8y-nixos-system-mule-24.11.20241025.18536bf
└───/nix/store/7qxz34d0wklbv2nqmbbq44p9dzgmwh17-system-path
    └───/nix/store/fwhq75376d2k4r4hll3zd6pavcf019xp-neovim-0.10.2
        └───/nix/store/q6r58zghqxdj9j006lrjahp383vh5a34-neovim-ruby-env
```
Seems that `programs.neovim.withRuby` does not do anything, enabling/disabling does not change anything in the system.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Disable `programs.neovim.withRuby`
2. `nixos-rebuild switch`
3. `neovim-ruby-env` is still installed

### Expected behavior

`neovim-ruby-env` is not installed

### Notify maintainers

@manveru
@rvolosatovs

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11.20241025.18536bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/wb6agba4kfsxpbnb5hzlq58vkjzvbsk6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351839
