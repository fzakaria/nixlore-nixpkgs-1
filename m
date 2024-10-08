From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.darling will not allow modification of the filetree
Date: Tue, 08 Oct 2024 21:57:12 +0000
Message-ID: <347357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347357
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing darling via `programs.darling.enable` and attempting to install development tools via `xcode-select --install` fails due to read-only permissions for the filetree.

Normally this would make sense since the filetree exists in `$out/libexec/darling`, but darling internally uses overlayfs to provide an upper and workdir. From what I am reading on the [archlinux wiki](https://wiki.archlinux.org/title/Overlay_filesystem#Usage) regarding overlays, a lower dir being read-only is fine, yet in this case it seems to result in the inability to create anything new.

Attempting a `chmod u+w` _seems_ to set the write `w` bit, but it doesn't seem to be perfect (some things still fail with no permissions).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install darling using the NixOS module (necessary for setuid)
2. `export DPREFIX=$(mktemp -d); darling shell` (the DPREFIX is to not make a file in your home)
3. Run `xcode-select --install`

### Expected behavior
A writable filesystem within the container and the ability to install this stuff, as is supported according to https://docs.darlinghq.org/known-working-software.html

### Notify maintainers

@zhaofengli 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347357
