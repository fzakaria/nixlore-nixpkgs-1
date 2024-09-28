From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scarab crashes on startup
Date: Sat, 28 Sep 2024 07:18:16 +0000
Message-ID: <345038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345038
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```console
❯ Scarab 
[19:14:36 INF] Launching...
[19:14:36 INF] Initializing to normal mode (.cctor)
[19:14:36 FTL] Fatal error in MainWindowViewModel startup!
System.IO.FileLoadException: Could not load file or assembly 'Microsoft.Extensions.DependencyInjection.Abstractions, Version=7.0.0.0, Culture=neutral, PublicKeyToken=adb9793829ddae60'. The located assembly's manifest definition does not match the assembly reference. (0x80131040)
File name: 'Microsoft.Extensions.DependencyInjection.Abstractions, Version=7.0.0.0, Culture=neutral, PublicKeyToken=adb9793829ddae60'
   at Scarab.ViewModels.MainWindowViewModel.Impl()
   at System.Runtime.CompilerServices.AsyncMethodBuilderCore.Start[TStateMachine](TStateMachine& stateMachine)
   at Scarab.ViewModels.MainWindowViewModel.Impl()
   at Scarab.ViewModels.MainWindowViewModel.OnInitialized() in /build/source/Scarab/ViewModels/MainWindowViewModel.cs:line 302
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Scarab from current nixos-unstable
2. Run `Scarab` within GNOME + Wayland (not tested with any other windowing systems)

### Expected behavior

It should not crash.

### Notify maintainers

@huantianad There's an [upstream PR by you](https://github.com/fifty-six/Scarab/pull/229); does that need to be released for Scarab to work?

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11pre684846.30439d93eb8b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345038
