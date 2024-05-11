From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Polkit not responding in GNOME
Date: Sat, 11 May 2024 10:00:03 +0000
Message-ID: <310805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310805
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am unable to perform privileged operations like mounting a drive. There is no Authorization required dialogue.

Additionally, several times per second I see the following in the journal:
```
.gnome-shell-wr[3391]: Unknown line 'loading "libpcsclite_real.so.1" failed: libpcsclite_real.so.1: cannot open shared object file: No such file or directory' from helper
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Log in to GNOME Shell session.
2. Try to open an external drive in Nautilus.

### Expected behavior

Authorization required dialogue should pop up.

### Additional context

<del>Looks like this might be a polkit issue:
```
$ sudo $(nix-build -A polkit)/lib/polkit-1/polkit-agent-helper-1
loading "libpcsclite_real.so.1" failed: libpcsclite_real.so.1: cannot open shared object file: No such file or directory
```
</del>

Actually, I am getting the error from `sudo`, polkit-agent did not even run yet:
```ShellSession
$ sudo echo
loading "libpcsclite_real.so.1" failed: libpcsclite_real.so.1: cannot open shared object file: No such file or directory
[sudo] password for jtojnar: 
```
### Notify maintainers
@NixOS/freedesktop

### Metadata

Using f1010e0469db743d14519a1efd37e23f8513d714 (nixos-unstable)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310805
