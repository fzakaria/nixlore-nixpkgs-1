From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: simple-scan: Scanner is not detected anymore on non-NixOS system that has sane set up
Date: Mon, 04 Dec 2023 08:34:22 +0000
Message-ID: <271989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271989
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`simple-scan` (as of `v44.0+`) is started, but does not find the connected scanner.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the `sane` package on the non-Nixos host usually the `sane-backends` equivalent to a NixOS
2. `simple-scan &` (flake using `nixos-23.11` branch)
3. Wait for physically connected scanner to be detected

### Expected behavior
Scanner is detected.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
When I override using `v42.5` of `simple-scan` the scanner is detected.

Also, there is another video device reported by `scanimage`:
```consoleSession
scanimage -L
device `v4l:/dev/video0' is a Noname Integrated Camera: Integrated C virtual device
device `plustek:libusb:003:002' is a Canon CanoScan N1240U/LiDE30 flatbed scanner
```
### Notify maintainers

@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux
copying path '/nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/7i525k013ds687vgp12lyhwmx79qd4qj-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

EDITED: Added as additional context the assumption that the host OS' sane libraries are installed to provide the `udev` entries, i. e. on Archlinux this is `pacman -S sane`.
Also changed the title accordingly.
Also corrected the version number of the `simple-scan` nix package that would still be able to pickup the host scanner setup.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271989
