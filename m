From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multimonitor on wayland CRASHES (Nvidia/PRIME)
Date: Tue, 30 Jul 2024 05:07:00 +0000
Message-ID: <331013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331013
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Nixos unstable on wayland doesnt work, nor does it work on X but i assume its because of ongoing efforts to remove X that something became deprecated then unusable. The issue is that you can see the compositor (wayland) keeps on trying to establish a connection to the monitor with the video linked in this issue but it fails multiple times (like flickering), then after awhile it restarts into  sddm. This issue is on KDE and Gnome and i assume this is a issue with nixos and wayland, mainly on the nixos side as i have not seen reports about this issue on other distros.

Note: this could be related to an issue with optimus and how it reacts with wayland, but i think this is still Nixos's domain as something might have been wrongly packaged

https://imgur.com/a/EY3A8r7

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be on the unstable branch
2.  (optional? this might be related, try nixos with a computer with optimus and possibly with nvidia)
3. Try kde plasma on wayland with another monitor connected

### Expected behavior
A clear and concise description of what you expected to happen.

The monitor should connect to the laptop without trying and failing the connection over and over again and eventually crashing and going back to sddm. On wayland.

### Screenshots
If applicable, add screenshots to help explain your problem.
https://imgur.com/a/EY3A8r7

I already send the link:

### Additional context
Add any other context about the problem here.

I made reports about this before:
https://www.reddit.com/r/linuxquestions/comments/1dr4q1u/wayland_and_multimonitor_not_working_on_nixos/
https://www.reddit.com/r/NixOS/comments/1dg1p4i/multimonitor_on_nixos_and_nvidia_broken_anyone/
https://www.reddit.com/r/linuxquestions/comments/1dilqzk/multimonitor_on_kde_and_nvidia_broken/
https://bugs.kde.org/show_bug.cgi?id=489592

The issue might have changed over the time i used nixos but its still there regardless.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown setting 'access-token'
 - version: `nix-env (Nix) 2.18.5`
warning: unknown setting 'access-token'
 - channels(root): `"nix-ld, nixos-21.11"`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331013
