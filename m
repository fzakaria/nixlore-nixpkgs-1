From: "sedrubal" <sedrubal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensnitch: Setting `services.opensnitch.settings.ProcMonitorMethod` causes error
Date: Mon, 29 Jul 2024 21:01:44 +0000
Message-ID: <330935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330935
X-GitHub-Login: sedrubal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting the option `services.opensnitch.settings.ProcMonitorMethod` to something else then `"ebpf"` brings this error:

```
A definition for option `services.opensnitch.settings.Ebpf.ModulesPath' is not of type `path'
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Sett `services.opensnitch.settings.ProcMonitorMethod = "proc";
2. rebuild

### Expected behavior
The config option `services.opensnitch.settings.Ebpf.ModulesPath` should be ignored in this case.

### Notify maintainers
 
@onny
@stuebinm

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32-hardened1, NixOS, 24.05 (Uakari), 24.05.20240727.8c50662`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - channels(se): `""`
 - nixpkgs: `/nix/store/d6533m6b80n3c9lia5kvaz59ad3fynwk-source
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330935
