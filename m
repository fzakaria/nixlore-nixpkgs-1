From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .steamtinkerlaunch-wrapped syntax errors
Date: Mon, 06 May 2024 09:02:48 +0000
Message-ID: <309510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309510
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install steamtinkerlaunch from current unstable
2. `steamtinkerlaunch vortex install`

### Expected behavior

Should install Vortex.

### Additional context

Log:

```console
❯ steamtinkerlaunch vortex install
/nix/store/irrjvphijf3l0as59hm6z8hnw9g4hfsn-steamtinkerlaunch-12.12/bin/.steamtinkerlaunch-wrapped: line 3708: [: : integer expression expected
/nix/store/irrjvphijf3l0as59hm6z8hnw9g4hfsn-steamtinkerlaunch-12.12/bin/.steamtinkerlaunch-wrapped: line 13044: : command not found
```

At this point, there's a "yad" window which is stuck: 
![image](https://github.com/NixOS/nixpkgs/assets/168301/c77070ff-7e4b-478e-b778-095e682dbf5d)

Cancelling and running a second time still runs into the second error, but seems to manage to install Vortex:

```console
❯ steamtinkerlaunch vortex install
/nix/store/irrjvphijf3l0as59hm6z8hnw9g4hfsn-steamtinkerlaunch-12.12/bin/.steamtinkerlaunch-wrapped: line 13044: : command not found
Could not start dynamically linked executable: /home/victor/my projects/tilde/.config/steamtinkerlaunch/proton/custom/GE-Proton9-4/files/bin/wine
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

### Notify maintainers

@urandom2

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05pre621993.25865a40d14b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309510
