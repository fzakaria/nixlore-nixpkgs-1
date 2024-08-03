From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling submodules for self doesn't work when referencing github repo from `nix run`
Date: Sat, 03 Aug 2024 20:41:27 +0000
Message-ID: <332073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332073
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to make available a rust program I made using nix and flakes. The problem is when I'm inside a local copy of the repo I can enable submodules but when I try to run the same command using the github reference, it fails with the same error it gave me at the very beginning when submodules where not enabled. (See https://github.com/NixOS/nix/issues/4423 for more information on submodules and flakes).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git clone --recurse-submodules -j8 https://github.com/ElrohirGT/Gr-ficasComputador`
2. `cd Gr-ficasComputador`
3. `nix run '.?submodules=1#hornystein'`
4. The 3rd command will probably fail in the compilation step of the program, this is fine. Is expected. What it I didn't expect was that when I try to run the same command without cloning the repo first, `nix run 'github:ElrohirGT/Gr-ficasComputador?submodules=1#hornystein'` it fails with:
https://github.com/user-attachments/assets/cf80ffcd-6a05-432f-aaf5-49cb2da4bca5

Which is exactly the same error I was getting before finding out you need to enable submodules in your flake command.

### Expected behavior
I expected the command `nix run '.?submodules=1#hornystein'` and `nix run 'github:ElrohirGT/Gr-ficasComputador?submodules=1#hornystein'` to be exactly the same in behaviour just that one uses the flake in . and the other downloads it.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332073
