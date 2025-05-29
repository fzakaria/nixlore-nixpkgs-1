From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave: `The SUID sandbox helper binary was found, but is not configured correctly.`
Date: Thu, 29 May 2025 09:14:53 +0000
Message-ID: <412023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412023
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I've configured `brave` like this:
```
  programs.firejail = {
    enable = true;
    wrappedBinaries = {
      brave = {
        executable = "${pkgs.brave}/bin/brave";
        profile = pkgs.writeText "brave.local" ''
          noblacklist ''${DOWNLOADS}
          whitelist ''${DOWNLOADS}
          include brave.profile
        '';
      };
  };
```
Using the LTS kernel, this works. However, when i use the hardened kernel, the following happens:
```
 ~  brave
Reading profile /nix/store/sy7ymrrhz50s0q5hlsm6wh93f152kazd-brave.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/brave.profile
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/brave.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/globals.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/chromium-common.profile
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/chromium-common.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/whitelist-run-common.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/whitelist-run-common.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/blink-common.profile
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/blink-common.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-common.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-common.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-devel.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-devel.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-exec.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-exec.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-interpreters.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-interpreters.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-programs.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-programs.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-xdg.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/disable-xdg.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/whitelist-common.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/whitelist-common.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/whitelist-runuser-common.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/whitelist-runuser-common.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/whitelist-usr-share-common.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/whitelist-usr-share-common.local
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/whitelist-var-common.inc
Reading profile /nix/store/af07q3shdlkywaqbkdyyv7bxxa96sd84-firejail-0.9.74/etc/firejail/whitelist-var-common.local
firejail version 0.9.74

Parent pid 2572, child pid 2574
Warning: An abstract unix socket for session D-BUS might still be available. Use --net or remove unix from --protocol set.
Base filesystem installed in 72.48 ms
Warning: Cannot confine the application using AppArmor.
Maybe firejail-default AppArmor profile is not loaded into the kernel.
As root, run "aa-enforce firejail-default" to load it.
Child process initialized in 135.35 ms
touch: cannot touch '/home/sperber/.local/share/applications/mimeapps.list': Read-only file system
[10:10:0529/110013.197852:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:163] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/flxniby0x72j867in9ynnskr8bskvsci-brave-1.78.102/opt/brave.com/brave/chrome-sandbox is owned by root and has mode 4755.
[0529/110013.206181:ERROR:third_party/crashpad/crashpad/util/process/process_memory_range.cc:75] read out of range
/nix/store/flxniby0x72j867in9ynnskr8bskvsci-brave-1.78.102/bin/.brave-wrapped: line 39:    10 Trace/breakpoint trap   (core dumped) "$HERE/brave" "$@"

Parent is shutting down, bye...
```
Setting `security.chromiumSuidSandbox.enable = true;` doesn't make a difference.

### Steps to reproduce

See above

### Expected behaviour

Normal launch

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250526.7848cd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sperber/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/sperber/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sperber/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sperber/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wb91j9c6gm6fqn30jxc4jf2nfs4mb4s8-lix-2.91.1/share`
 - nixpkgs: `/nix/store/2d4cws3k4ypb9kvln8qh8ikpd5j5r89l-source`

### Notify maintainers

@uskudnik
@rht
@jefflabonte
@nasirhm
@buckley310
@matteopacini

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412023
