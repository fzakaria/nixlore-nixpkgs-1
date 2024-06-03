From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.plasma-mobile: references non-existent libexec/plasma-dbus-run-session-if-needed
Date: Mon, 03 Jun 2024 16:32:08 +0000
Message-ID: <316958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316958
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Plasma6's `share/wayland-sessions/plasma-mobile.desktop` comes with an invalid `Exec=` entry. Additionally, `kdePackages.plasma-mobile` doesn't expose `passthru.providedSessions`.

### Steps To Reproduce
```
❯ nix build .#kdePackages.plasma-mobile

❯ head result/share/wayland-sessions/plasma-mobile.desktop 
...
[Desktop Entry]
Exec=/nix/store/qh41mpz2lfvcaz8f24df7pp2cj5k0xbp-plasma-mobile-6.0.5/libexec/plasma-dbus-run-session-if-needed /nix/store/qh41mpz2lfvcaz8f24df7pp2cj5k0xbp-plasma-mobile-6.0.5/bin/startplasmamobile
...
❯ ls /nix/store/qh41mpz2lfvcaz8f24df7pp2cj5k0xbp-plasma-mobile-6.0.5/libexec/plasma-dbus-run-session-if-needed
"/nix/store/qh41mpz2lfvcaz8f24df7pp2cj5k0xbp-plasma-mobile-6.0.5/libexec/plasma-dbus-run-session-if-needed": No such file or directory (os error 2)
```
Also:
```
❯ nix eval .#kdePackages.plasma-mobile.providedSessions
error: flake 'git+file:///home/someone/Sources/nixpkgs/.worktree/master' does not provide attribute 'packages.x86_64-linux.kdePackages.plasma-mobile.providedSessions', 'legacyPackages.x86_64-linux.kdePackages.plasma-mobile.providedSessions' or 'kdePackages.plasma-mobile.providedSessions
❯ nix eval .#plasma5Packages.plasma-mobile.providedSessions
[ "plasma-mobile" ]
```
### Notify maintainers

@NixOS/qt-kde

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ git rev-parse HEAD
7905cd855cdac8dee2daaa0926f4f9217a7c57aa
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316958
