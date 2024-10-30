From: "camerondugan" <camerondugan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmuxPlugins.continuum
Date: Wed, 30 Oct 2024 06:24:55 +0000
Message-ID: <352290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352290
X-GitHub-Login: camerondugan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Only loads when used with home-manager. Normal programs.tmux.plugins doesn't load the plugin.

### Steps To Reproduce
Steps to reproduce the behavior:
```nix
# configuration.nix
programs.tmux = {
    enable = true;
    plugins = with pkgs.tmuxPlugins; [
    resurrect
    continuum
    ];
    extraConfig = ''
         set -g status-right 'Continuum should say 15 -> #{continuum_status}'
    '';
};
```
the way to get it to work is in home-manager:
```nix
# home-manager.nix
programs.tmux = {
    enable = true;
    plugins = with pkgs.tmuxPlugins; [
    resurrect
    {
        plugin = continuum
        extraConfig=''
             set -g status-right 'Continuum does say 15 -> #{continuum_status}'
        '';
    ];
   
};
```
### Expected behavior

Continuum should load if listed in plugins list, but doesn't as evident from status-right missing what continuum would provide.

### Notify maintainers

@ronanmacf

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1-zen1, NixOS, 24.05 (Uakari), 24.05.5993.cd3e8833d706`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"catppuccin, home-manager-24.05.tar.gz, nixos-24.05, nixos-hardware, plasma-manager, stable-24.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352290
