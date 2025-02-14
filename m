From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nushell: nushellMsgPackz broken pipe
Date: Fri, 14 Feb 2025 22:13:20 +0000
Message-ID: <382152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382152
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I updated today, and apparently Nushell is broken.

### Steps to reproduce

Switch or Use unstable branch, and `nix-shell -p nushell`

### Expected behaviour

Install nushell fine. idk

### Screenshots

_No response_

### Relevant log output

```console
nushellMsgPackz> building '/nix/store/h4vqzxrxdfan0h0zvc3kb7agli87smh1-nushellMsgPackz.drv'
perl-5.40.0-env> building '/nix/store/ma1r7m1vh5qbxlminx40rkpln1qglvm3-perl-5.40.0-env.drv'
wireplumber-extra-scrips> created 0 symlinks in user environment
wireplumber-lv2-plugins> created 0 symlinks in user environment
nushellMsgPackz> Error: nu::shell::io::broken_pipe
nushellMsgPackz>
nushellMsgPackz>   × I/O error
nushellMsgPackz>   ╰─▶   × PluginWrite could not flush
nushellMsgPackz>
nushellMsgPackz>    ╭────
nushellMsgPackz>  1 │ crates/nu-plugin-core/src/interface/mod.rs:117:17
nushellMsgPackz>    · ────────────────────────┬────────────────────────
nushellMsgPackz>    ·                         ╰── Broken pipe
nushellMsgPackz>    ╰────
nushellMsgPackz>
X-Restart-Triggers-reload-systemd-vconsole-setup> building '/nix/store/4f453ka36b3sxsbnwhkygnjz3adha8bj-X-Restart-Triggers-reload-systemd-vconsole-setup.drv'
perl-5.40.0-env> created 481 symlinks in user environment
error: builder for '/nix/store/h4vqzxrxdfan0h0zvc3kb7agli87smh1-nushellMsgPackz.drv' failed with exit code 1;
       last 11 log lines:
       > Error: nu::shell::io::broken_pipe
       >
       >   × I/O error
       >   ╰─▶   × PluginWrite could not flush
       >
       >    ╭────
       >  1 │ crates/nu-plugin-core/src/interface/mod.rs:117:17
       >    · ────────────────────────┬────────────────────────
       >    ·                         ╰── Broken pipe
       >    ╰────
       >
       For full logs, run 'nix log /nix/store/h4vqzxrxdfan0h0zvc3kb7agli87smh1-nushellMsgPackz.drv'.
```

### Additional context

_No response_

### System metadata

```nu
●   nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-cachyos, NixOS, 25.05 (Warbler), 25.05.20250201.3a22805`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/linuxmobile/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/linuxmobile/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/linuxmobile/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/linuxmobile/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zvgjy210k4inc0gwbhy0z83ifvaccs2k-lix-2.91.1/share`
 - nixpkgs: `/nix/store/hjb1rqv2mfs5ny47amj2gsc8xk05x5g6-source`
```

### Notify maintainers


@Br1ght0ne @johntitor @joaquintrinanes 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382152
