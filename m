From: "thom-cameron" <thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?VST2_plugins_from_nixpkgs_can=E2=80=99t_be_opened_in_Ardour?=
Date: Thu, 09 May 2024 10:28:21 +0000
Message-ID: <310307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310307
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The patched version of Ardour in nixpkgs is not able to open VST2 audio plugins also installed from nixpkgs.

All VST2 plugins are detected, but say they can’t be opened by Ardour. For example, having installed the ardour and lsp-plugins nixpkgs packages, the Ardour plugin manager shows the status “Error”:

![image](https://github.com/NixOS/nixpkgs/assets/136716995/cc808ae1-ce52-462d-8b70-048515c0b8e8)

The error given for one of the VST2 plugins is:
```
[Info]: Scanning: /nix/store/zr21f4ff9f16rd0if4pwqdg2hycldxxr-lsp-plugins-1.2.13/lib/lv2/lsp-plugins.lv2/lsp-plugins-lv2.so
[ERROR]: Missing entry method in VST2 plugin '/nix/store/zr21f4ff9f16rd0if4pwqdg2hycldxxr-lsp-plugins-1.2.13/lib/lv2/lsp-plugins.lv2/lsp-plugins-lv2.so'
[WARNING]: Cannot open VST2 module '/nix/store/zr21f4ff9f16rd0if4pwqdg2hycldxxr-lsp-plugins-1.2.13/lib/lv2/lsp-plugins.lv2/lsp-plugins-lv2.so'
Scan Failed.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Ardour and some VST2 plugins from nixpkgs (e.g. "ardour" and "lsp-plugins" packages)
2. Open Ardour and scan for plugins

### Expected behavior
The plugins are detected and can be used.

### Additional context
I'm running NixOS 23.11 and installing these things declaratively with home-manager. i.e.:
```nix
  home.packages = with pkgs; [
    <other stuff>
    ardour
    lsp-plugins
  ];
```
### Notify maintainers

@cillianderoiste
@magnetophon
@mitchmindtree
@PowerUser64

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
thom@nix-lat:~
> nix-shell -p nix-info --run "nix-info -m"         
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.20240506.27c1399`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(thom): `""`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310307
