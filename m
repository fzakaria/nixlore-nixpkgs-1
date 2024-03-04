From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roon-server cannot be connected to, missing binaries
Date: Mon, 04 Mar 2024 15:40:46 +0000
Message-ID: <293282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293282
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A fresh roon-server cannot be connected to due to some missing binaries:
```
...
03/04 16:34:06 Trace: [remoting/remotingserverv2] SENT NONFINAL DistributedBroker.UpdatesChangedResponse={ IsSupported=True WasJustUpdated=False Status='Installing' HasChangeLog=False AvailableVersion={ MachineValue=200001368 DisplayValue='2.0 (build 1368) production' Branch='production' } CurrentVersion={ MachineValue=200001272 DisplayValue='2.0 (build 1272) production' Branch='production' } }
03/04 16:34:06 Error: [appupdater] While installing update: System.ArgumentException: Executable 'tar' doesn't exist
   at Base.ChildProcessBase.Start()
   at Base.ChildProcess.Start()
   at Sooloos.Updater.<>c__DisplayClass42_0.<InstallUpdate>b__0(Object <p0>)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Start a fresh roon-server using nixos modules
2. Open roon app and try to connect to it
3. see the error

### Expected behavior

I should be able to connect to the fresh roon server.

### Screenshots

![signal-2024-03-04-163842](https://github.com/NixOS/nixpkgs/assets/14830/b931d693-7a21-4483-b09b-7f7617c131b4)

### Additional context
n/a

### Notify maintainers

@lovesegfault @Steell

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.13, NixOS, 24.05 (Uakari), 24.05.20240224.73de017`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/gzv0nsm8d5js3wzq2mr1sv9lfp1iyail-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293282
