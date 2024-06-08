From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MuseScore does not detect Muse Sounds Manager
Date: Sat, 08 Jun 2024 08:39:55 +0000
Message-ID: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`musescore` (`4.3.1`/`4.3.2`/`4.4.0`/`4.4.1`) packaged in `nixpkgs-unstable` does not detect Muse Sounds Manager. The Muse Sounds profile is greyed out and cannot be used; leaving only MuseScore Basic available to use.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `musescore` from `nixpkgs-unstable` (at the time of updating, version `4.3.2`)
2. Use the unofficially packaged [`muse-sounds-manager-nix`](https://github.com/thilobillerbeck/muse-sounds-manager-nix)) flake.
3. Open MuseScore either from the desktop entry or via `mscore` in a terminal, visit `View > Playback Setup` in the top bar, to check for available playback sounds to use.

### Expected behavior
The Muse Sounds profile should be available to use and not greyed out.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/43757589/7e4fbdc8-772a-4b7d-921f-01490bc2c4fe)

### Additional context
I have acknowledged the fact that although the mentioned Muse Sounds Manager package is unofficially packaged, **the package works with the AppImage Version of MuseScore** (packaged officially [here](https://musescore.org/en/download)), so I don't think this is the problem with the Muse Sounds Manager flake.

Below is the screenshot of what the Playback Setup window should look like, taken from the AppImage version while opening the same score as the previous screenshot.

![image](https://github.com/NixOS/nixpkgs/assets/43757589/db496538-0d40-4874-a3e8-1dd27ee9f2e8)

I have tried reinstalling Muse Sounds Manager itself and reinstalling each Muse Sounds, but the issue persists.

My entire system configuration files are [here](https://github.com/fdnt7/nix-config).

### Notify maintainers

@vandenoever @doronbehar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.11 (Vicuña), 24.11.20240605.e8057b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8s55w0927lh3mdbkxf434zb0c5hqsz8z-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318210
