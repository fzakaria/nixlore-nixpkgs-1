From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 32-bit Source Engine games can't load their own files
Date: Fri, 31 May 2024 21:05:24 +0000
Message-ID: <316251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316251
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
32-bit Source Engine games can't load their own files. This manifests as the games either never loading their main menu (in the case of Counter-Strike: Source) or showing an unusual loading screen that never progresses (as in the case of Left 4 Dead 2). 64-bit Source Engine games (Team Fortress 2) are unaffected.

The in-game console will show errors saying that assets could not be found. I have validated that these assets are present and valid within the games installation.

See https://github.com/ValveSoftware/Source-1-Games/issues/6030.

This occurs with the native and Proton versions of the game.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start a 32-bit Source Engine game
2. Observe endless loading screen

### Expected behavior
32-bit Source Engine games can be played.

### Screenshots
Unusual Left 4 Dead 2 loading screen:
![image](https://github.com/ValveSoftware/Source-1-Games/assets/6444703/baee68f6-329c-45f9-8fec-0e842ac02612)

### Additional context
Forcing Left 4 Dead 2 to load into a specific map as part of its launch arguments will work, but no audio assets will be loaded and attempting to change audio settings will cause the pause menu to become invisible. The in-game console will show that the audio assets could not be loaded.

This bug also affected NixOS 23.11.

### Notify maintainers
@jagajaga @jonringer

### Metadata
```console
[adamc@desktop:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.11-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240530.d24e7fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/i3nnamjy3zl9qx90wfsxq3zqdw2q3l50-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316251
