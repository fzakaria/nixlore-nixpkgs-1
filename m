From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus-run-session requres dbus-daemon
Date: Fri, 03 May 2024 10:42:30 +0000
Message-ID: <308771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308771
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`dbus-run-session` invokes `dbus-daemon` but the latter isn't in its path, so it doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run a command like `${pkgs.dbus}/bin/dbus-run-session ${pkgs.sway}/bin/sway`
2. Get this error (ran with strace to demonstrate)
```
May 03 19:37:42 mycomputer strace[70019]: execve("/nix/store/3s47g2m09pnbyqvpp821glb7yyrvdc3v-dbus-1.14.10/bin/dbus-run-session", ["/nix/store/3s47g2m09pnbyqvpp821g"..., "--", "/nix/store/xxf1v5ip0x2zxzmbwyn0r"..., "--config", "/nix/store/wx2f3v77r0jnnpx8wh2lj"...], 0x7ffe55b52668 /* 15 vars */) = 0
May 03 19:37:42 mycomputer strace[70019]: /nix/store/75z08g61295hkzxc6xrv6h2cz158vkzv-strace-6.8/bin/strace: Process 70023 attached
May 03 19:37:42 mycomputer strace[70019]: [pid 70023] execve("/nix/store/26zdl4pyw5qazppj8if5lm8bjzxlc07l-coreutils-9.3/bin/dbus-daemon", ["dbus-daemon", "--nofork", "--print-address", "4", "--session"], 0x7ffeeab30be8 /* 15 vars */) = -1 ENOENT (No such file or directory)
May 03 19:37:42 mycomputer strace[70019]: [pid 70023] execve("/nix/store/sn1hi205k632b3l13dwxdwx4f0mf7ysr-findutils-4.9.0/bin/dbus-daemon", ["dbus-daemon", "--nofork", "--print-address", "4", "--session"], 0x7ffeeab30be8 /* 15 vars */) = -1 ENOENT (No such file or directory)
May 03 19:37:42 mycomputer strace[70019]: [pid 70023] execve("/nix/store/22fcki4y6mwqah9rmh1d0qh5jiw32y70-gnugrep-3.11/bin/dbus-daemon", ["dbus-daemon", "--nofork", "--print-address", "4", "--session"], 0x7ffeeab30be8 /* 15 vars */) = -1 ENOENT (No such file or directory)
May 03 19:37:42 mycomputer strace[70019]: [pid 70023] execve("/nix/store/ii9ma4ck06pcb9g3v9hdg8bx9cga4ax3-gnused-4.9/bin/dbus-daemon", ["dbus-daemon", "--nofork", "--print-address", "4", "--session"], 0x7ffeeab30be8 /* 15 vars */) = -1 ENOENT (No such file or directory)
May 03 19:37:42 mycomputer strace[70019]: [pid 70023] execve("/nix/store/hacx6zmpap5vcqa2bbl2gqlmdc7bi3vg-systemd-254.10/bin/dbus-daemon", ["dbus-daemon", "--nofork", "--print-address", "4", "--session"], 0x7ffeeab30be8 /* 15 vars */) = -1 ENOENT (No such file or directory)
May 03 19:37:42 mycomputer strace[70019]: [pid 70023] execve("/nix/store/26zdl4pyw5qazppj8if5lm8bjzxlc07l-coreutils-9.3/sbin/dbus-daemon", ["dbus-daemon", "--nofork", "--print-address", "4", "--session"], 0x7ffeeab30be8 /* 15 vars */) = -1 ENOENT (No such file or directory)
May 03 19:37:42 mycomputer strace[70019]: [pid 70023] execve("/nix/store/sn1hi205k632b3l13dwxdwx4f0mf7ysr-findutils-4.9.0/sbin/dbus-daemon", ["dbus-daemon", "--nofork", "--print-address", "4", "--session"], 0x7ffeeab30be8 /* 15 vars */) = -1 ENOENT (No such file or directory)
May 03 19:37:42 mycomputer strace[70019]: [pid 70023] execve("/nix/store/22fcki4y6mwqah9rmh1d0qh5jiw32y70-gnugrep-3.11/sbin/dbus-daemon", ["dbus-daemon", "--nofork", "--print-address", "4", "--session"], 0x7ffeeab30be8 /* 15 vars */) = -1 ENOENT (No such file or directory)
May 03 19:37:42 mycomputer strace[70019]: [pid 70023] execve("/nix/store/ii9ma4ck06pcb9g3v9hdg8bx9cga4ax3-gnused-4.9/sbin/dbus-daemon", ["dbus-daemon", "--nofork", "--print-address", "4", "--session"], 0x7ffeeab30be8 /* 15 vars */) = -1 ENOENT (No such file or directory)
May 03 19:37:42 mycomputer strace[70019]: [pid 70023] execve("/nix/store/hacx6zmpap5vcqa2bbl2gqlmdc7bi3vg-systemd-254.10/sbin/dbus-daemon", ["dbus-daemon", "--nofork", "--print-address", "4", "--session"], 0x7ffeeab30be8 /* 15 vars */) = -1 ENOENT (No such file or directory)
May 03 19:37:42 mycomputer strace[70023]: dbus-run-session: failed to execute message bus daemon 'dbus-daemon': No such file or directory
```

### Expected behavior
This should just work.

### Screenshots

### Additional context

A simple workaround is to do `--dbus-daemon ${pkgs.dbus}/bin/dbus-daemon`.  This works for explicit calls, but fails for other programs (sway) that run `debus-run-session` internally with a default command line.

### Notify maintainers

No maintainers, but maybe @alyssais could weigh in.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/nkskw6n4swnlxjrwv47mpb4a4h8r85wg-stdenv-linux
copying path '/nix/store/nkskw6n4swnlxjrwv47mpb4a4h8r85wg-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.6759.0638fe2715d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308771
