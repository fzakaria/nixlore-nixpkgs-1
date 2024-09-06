From: "sburris0" <sburris0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sway display scaling is broken when using flakes
Date: Fri, 06 Sep 2024 00:11:56 +0000
Message-ID: <339933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339933
X-GitHub-Login: sburris0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This may seem like a sway bug, but I am reporting it here because the heart of the problem is a flake-built configuration is behaving differently than a non-flake configuration.

I've been using sway for a long time without any issues on a laptop connected to a usb-c hub via HDMI to a second monitor. I have this second monitor configured with `output DP-5 scale 1.5 resolution 3840x2160@59.996Hz position 1440,0`. Lately, I've been trying to convert my non-flake config into a flake. When I boot a configuration built from a flake (using the same version of sway (1.9) and nixos (24.05)), my second monitor does not work. I notice that somehow this seems to revolve around configuring output scale. It also seemed to not allow changing away from `3840x2160 @ 30.000 Hz` to `3840x2160 @ 59.996 Hz`

There are two facets of the same misbehavior:
1. There is no output on the second monitor and sway reports the following error:
```
[wlr] [types/output/swapchain.c:109] Swapchain for output 'DP-5' failed test
[sway/config/output.c:525] Failed to commit output DP-5
```
I tried using the git version of sway via nix-community/nixpkgs-wayland (a related-looking issue was fixed) and the error is different but the behavior is the same, no output on the second monitor.

2. Scaling seems to be broken
I can remove the output configuration for this monitor from my config and there is output on the display. I check `swagmsg -t get_outputs`, and see that the second monitor has a scale of `1.0`. If I had the configuration back, reload sway, and check again, it is still `1.0`.

It seems like something is blocking scaling, which is only a fatal issue when first starting sway.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build a configuration from a flake with sway and no display manager
2. Configure scaling on a second monitor in sway's config
4. Boot into the generation
5. Log in and type `sway`
6. Observe second monitor not having any output, and error in tty once it exits.

### Expected behavior
I expect sway to be able to output to my second monitor in a flake-built configuration where it does in a non-flake configuration.

### Additional context
It is somewhat strange to me that the monitor is listed as "DP-5" despite being connected via HDMI cable/ports, but this has always been the case.

### Notify maintainers
@primeos @colemickens (apologies if I should be pinging flake devs that I am unaware of)

### Metadata
```console
- system: `"x86_64-linux"`
- host os: `Linux 6.9.3, NixOS, 24.05  (Uakari), 24.05.20240721.63d37cc`
- multi-user?: `yes`
- version: `nix-env (Nix 2.18.5`
- channels(root): `"home-manager, nixos-24.05, nixos-hardware, nixpkgs-unstable"`
- nixpkgs: `/nix/store/lzhqf5y9dcgfkg5f7f96jjc814pgrsqy-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339933
