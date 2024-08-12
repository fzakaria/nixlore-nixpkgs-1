From: "jirafey" <jirafey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vencord: opening settings crashes discord/webcord-vencord on stable
Date: Mon, 12 Aug 2024 13:53:17 +0000
Message-ID: <334141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334141
X-GitHub-Login: jirafey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Opening settings crashes discord/webcord-vencord desktop applications on stable NixOS release 24.05

### Steps To Reproduce
Steps to reproduce the behavior:
1. On NixOS 24.05 add discord to systemPackages as:
```nix
  (pkgs.discord.override {  withVencord = true;})
 ```
or just add `webcord-vencord` to systemPackages
2. Open Discord
3. Open Settings
4. See it crashing
`webcord-vencord`:
![image](https://github.com/user-attachments/assets/b059fc89-da5d-45be-acfc-6f5ecd58f2f0)
`(pkgs.discord.override {  withVencord = true;})`:
![image](https://github.com/user-attachments/assets/163c62bc-a6ad-4338-b818-d4b6635e4371)
This is 0.0.60 discord

### Expected behavior
Opening settings should open settings menu.

### Screenshots
If applicable, add screenshots to help explain your problem.
![image](https://github.com/user-attachments/assets/2ee375dc-7aa8-47bc-9d88-530f98da6b6a)

### Additional context
Add any other context about the problem here.
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
[73114:0812/154653.746937:ERROR:atom_cache.cc(229)] Add chromium/from-privileged to kAtomsToCache
[73114:0812/155004.540825:ERROR:node_bindings.cc(159)] Fatal error in V8: v8::HandleScope::CreateHandle() Cannot create a handle without a HandleScope
Segmentation fault (core dumped)
The errors from the devTools console are quite big but I can provide them if that will be helfpul.

### Notify maintainers
@Scrumplex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, NixOS, 24.05 (Uakari), 24.05.20240727.8c50662`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-hardware"`
 - nixpkgs: `/nix/store/d6533m6b80n3c9lia5kvaz59ad3fynwk-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334141
