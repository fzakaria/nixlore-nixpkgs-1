From: "pxp9" <pxp9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Warp-taskbar crashes because GTK or does not find its files.
Date: Wed, 21 Aug 2024 07:21:49 +0000
Message-ID: <336280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336280
X-GitHub-Login: pxp9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Warp-taskbar does not open beacuse a GTK assertion.

### Steps To Reproduce
Steps to reproduce the behavior:

I am using a `flake.nix` with the nixpkgs inputs are on master branch.
```nix
nixpkgs.url = "github:nixos/nixpkgs/master";
```
Also I have tried with `nixos-unstable` branch.

1.  Put the following snippet in you conf
```nix
systemd.packages = [ pkgs.cloudflare-warp ]; # for warp-cli
systemd.targets.multi-user.wants = [ "warp-svc.service" ]; # causes warp-svc to be started automatically
services.cloudflare-warp.enable = true;

environment.systemPackages = [ pkgs.cloudflare-warp ]; # for warp-svc
```
or
```nix
environment.systemPackages = [ pkgs.cloudflare-warp ]; # for warp-svc
```
### Expected behavior

The expected behavior when you install the package `cloudflare-warp` is that you can open `warp-taskbar` program (2nd conf snippet). As you can see in first screenshot, it complains about a folder. Probably because conf of this program is not binded to `/usr`.

As it is explained in this issue #323580.

for some reason this behavior is different if you enable `warp` service (1st conf snippet).

### Screenshots

### 2nd conf behavior

![image](https://github.com/user-attachments/assets/5933cb23-5345-4e73-b28d-c11833a2dda0)

### 1st conf behavior

#### A capture of the journal

![image](https://github.com/user-attachments/assets/f20e4fc9-1cfd-462e-a3d4-bd7a30849d6d)

### Additional context
this a new issue because @marcusramberg wants to close previous one #213177.

### Notify maintainers

@marcusramberg
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336280
