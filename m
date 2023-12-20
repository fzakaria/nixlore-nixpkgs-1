From: "StarLederer" <StarLederer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCodium (with extensions) is unable to install extensions onto remotes due to missing `.config` directory
Date: Wed, 20 Dec 2023 15:41:57 +0000
Message-ID: <275669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275669
X-GitHub-Login: StarLederer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
VSCodium built using `vscode-with-extensions` (and `vscode = vscodium`) is unable to install extensions onto remotes when connecting using [Open Remote - SSH](https://github.com/jeanp413/open-remote-ssh) because it expects to find the extensions' respective VSIX in `.config/VSCodium/CachedExtensionVSIXs` which, of course, is missing when installing VSCode from Nix.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build VSCode(ium) with Open Remote - SSH ([VSIX](https://open-vsx.org/api/jeanp413/open-remote-ssh/0.0.45/file/jeanp413.open-remote-ssh-0.0.45.vsix)) and any extension that requires VSCode server functionality, e.g [ESLint](https://search.nixos.org/packages?channel=23.11&show=vscode-extensions.dbaeumer.vscode-eslint).
2. Get an FHS-compliant SSH remote (Nix remotes won't work with this extension but I am planning to contribute soon), e.g. a [Debian](https://hub.docker.com/_/debian) container.
3. Connect to that remote using the extension (`f1` -> `Remote-SSH: Connect to Host...`).
4. Open the extensions panel.
5. Attempt to `Install in SSH` any extension that requires it, e.g ESLint.

### Expected behavior
The extension installs on the remote and becomes usable.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/55361752/d7f782d1-9b5c-4d2b-9bb0-98d270a951ad)

### Additional context
~~This might be solvable by Open Remoe - SSH and I've opened an [issue for it](https://github.com/jeanp413/open-remote-ssh/issues/124)~~. Update: Maintainer claims that it is part of VSCode and not part of their extension.

I also have an idea how to solve this by building the extension cache using Nix and symlinking it to where it is expected but I am not sure if this is a good idea, especially considering that I am not using Home Manager.

### Notify maintainers

@synthetica @bobby285271 @ludovicopiero

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231124.8b8c940`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275669
