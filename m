From: "aWeinzierl" <aWeinzierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-fhs is unable to deal with permission requests
Date: Thu, 24 Oct 2024 18:59:20 +0000
Message-ID: <350991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350991
X-GitHub-Login: aWeinzierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When you want to save a file in VSCode at a location where you need sudo, VSCode fails saving with a toast in which it offers you to try saving with sudo permission and opens the corresponding (Gnome) permission elevation dialogue.

With vscode-fhs, however, the post simply shows "Failed to save 'filename.fileending: User did not grant permission." 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open file which needs sudo permission to save
2. Make a change
3. Ctrl+S
4. Click Retry as sudo
5. See `Failed to save 'configuration.nix': User did not grant permission.`
6. Retry button returns same toast

### Expected behavior
Clicking "Retry as Sudo" opens a dialogue requesting sudo credentials.

### Screenshots
![image](https://github.com/user-attachments/assets/e42301a1-4132-4474-aafb-5231b535ef90)
![image](https://github.com/user-attachments/assets/db30dc3f-2181-43e6-9315-5405d917ba4e)

### Additional context
The `vscode` package seems to do the right thing.

### Notify maintainers
@eadwu 
@Synthetica9 
@bobby285271 
@JohnRTitor 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11pre695081.1997e4aa5143`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350991
