From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mullvad-browser: H264 decoding is broken on FFmpeg 7+
Date: Tue, 29 Oct 2024 20:22:02 +0000
Message-ID: <352181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352181
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

MPEG-4 and other video containers using the H264 codecs can no longer be played on Mullvad Browser 13.5.7.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Open any sort of H264-encoded video in the Mullvad Browser
2. Behold as the video refuses to play, and you get a log message with something along the lines of `H264/AAC codecs unsupported`.

### Expected behavior

H264 decoding would work, like it did a few releases ago.

### Additional context

https://github.com/flathub/net.mullvad.MullvadBrowser/issues/54#issuecomment-2426919705
https://github.com/mullvad/mullvad-browser/issues/337

### Possible solutions

1. Wait until the Mullvad Browser rebases to Firefox ESR 128, which fully supports FFmpeg 7.
2. Pin the package to FFmpeg 6, to Emily's dismay.

### Notify maintainers

@felschr
@panicgh

### Metadata

Mostly irrelevant; it's just NixOS.
- system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Velociraptor), 2f3f603`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-dev-pre20241027-f55ed83`
 - System type: `x86_64-linux`
 - Additional system types: `i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux`
 - Features: `gc, signed-caches`
 - System configuration file: `/etc/nix/nix.conf`
 - User configuration files: `<very long, omitted>`
 - Store directory: `/nix/store`
 - State directory: `/nix/var/nix`
 - Data directory: `/nix/store/kcdssbj4zk94dix3cvimw8gsfzb7xpsi-lix-2.92.0-dev-pre20241027-f55ed83/share`
 - nixpkgs: `/nix/store/lp9byv725lgdkkk2cvip0p7mjbamch06-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352181
