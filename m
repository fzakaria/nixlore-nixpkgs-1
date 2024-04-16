From: "TimoVerbrugghe" <TimoVerbrugghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PPSSPP - Consider not using system ffmpeg (USE_SYSTEM_FFMPEG = false)
Date: Tue, 16 Apr 2024 19:49:02 +0000
Message-ID: <304616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304616
X-GitHub-Login: TimoVerbrugghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When adding the ppsspp package (or any of its derivates such as ppsspp-sdl-wayland) and running a game, I would get very severe graphical glitches during cutscene or video playback. After reaching out to the PPSSPP team, they mentioned that building with the USE_SYSTEM_FFMPEG flag set to true can cause these issues and is not recommended.

After locally building PPSSPP using the package.nix file from this repo modified to have USE_SYSTEM_FFMPEG = false (and removing the ffmpeg_4 build inputs), I can confirm that the games that I used to have graphical glitches on, now work perfectly.

I can create a pull request for this but this is my first time working with packaging in nix and wanted to see if there was a specific reason why USE_SYSTEM_FFMPEG is used (or if it's maybe against design principles of nix to use bundled ffmpeg libraries in apps)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install package ppsspp as normal -> you get behaviour similar to the before screenshot
2. Install package ppsspp using modified package.nix that has USE_SYSTEM_FFMPEG = false -> you get behaviour similar to the after screenshot

### Expected behavior
The after behaviour is expected.

### Screenshots
Before:
https://github.com/NixOS/nixpkgs/assets/7707120/de327bb9-0f0c-4a17-8c81-06a44984836c
https://github.com/NixOS/nixpkgs/assets/7707120/a6a0e175-274e-4419-a5d6-af5dde5c0829

After:
![Screenshot_20240416_214353](https://github.com/NixOS/nixpkgs/assets/7707120/ae1ef696-78ba-48b4-803c-c7652d395940)

### Notify maintainers
@AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
[root@gamer:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6, NixOS, 24.05 (Uakari), 24.05.20240416.5672bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3kwj19dbdfxnjbcns4hw307ylhz3wgrm-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304616
