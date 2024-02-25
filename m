From: "doolphin" <doolphin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cisco Packet Tracer 8 install broken
Date: Sun, 25 Feb 2024 22:30:36 +0000
Message-ID: <291445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291445
X-GitHub-Login: doolphin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I install packet tracer 8.2.1 and run it, it launches, but gives a pop up error Titled, "Cisco Packet Tracer - Missing Script Module" with a description, "Required Script Modules do not appear to be running. Please reinstall Cisco Packet Tracer."

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download CiscoPacketTracer_821_Ubuntu_64bit.deb from cisco netacad and verify its checksum.
2. Add it to your nix cache with $nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer_821_Ubuntu_64bit.deb
3. In /etc/configuration.nix
4. Add pkgs.ciscoPacketTracer8 to package list
5. nixos-rebuild switch
6. Launch packet tracer 8

### Expected behavior
Ideally, packet tracer should launch with no issues, and the scripts (including pre-installed and necessary scripts) would work.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/10409356/7e1c4357-2894-409e-9acf-c5b275d0bb87)
![image](https://github.com/NixOS/nixpkgs/assets/10409356/52ab7e86-badd-46bd-9d0e-638f258141cf)

### Additional context
Add any other context about the problem here.
Not only is it unable to load the scripts, but it cannot see them. I have verified that the .pts files exist in the correct location on install, but trying to add them yields no results.

### Notify maintainers
@lucasew

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3, NixOS, 23.11 (Tapir), 23.11.20240201.25e3d4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291445
