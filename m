From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: decklink: enabling kernel module causes freezes in firefox + obs
Date: Thu, 25 Jan 2024 05:42:33 +0000
Message-ID: <283669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283669
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This behavior is very odd. When `hardware.decklink.enable` is true for my PC with a DeckLink Quad HDMI Recorder installed, Firefox has freezing fits (especially on right click context menu) and OBS simply hangs on start until it receives a `^\`.

The DeckLink works fine in Windows, so I can at least rule out defective hardware.

I wonder if this could be fixed with a simple update of the driver?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Given that this might be specific to my hardware, I'm not sure it can be reproduced. However...
2. Try right clicking in Firefox.
3. Try starting OBS Studio. For the record, this seems to happen whether or not I explicitly enable Decklink support in my config for OBS Studio.

### Expected behavior
Not that.

### Screenshots
N/A

### Additional context
- Motherboard: ASUSTeK COMPUTER INC. TUF GAMING X570-PLUS _WI-FI_
- Processor: AMD Ryzen™ 9 5900X × 24
- GPU: NVIDIA GeForce RTX™ 3080
```
$ lspci | grep DeckLink
05:00.0 Multimedia video controller: Blackmagic Design DeckLink Quad HDMI Recorder
```
### Notify maintainers

@hexchen

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 23.11 (Tapir), 23.11.20240122.d7f206b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - channels(eliza): `""`
 - nixpkgs: `/nix/store/2xgpqy6dyicqnhwym6nnaysd8mzrwkr8-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283669
