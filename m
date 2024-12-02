From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unstable intel graphics on NixOS 24.11 Plasma 6
Date: Mon, 02 Dec 2024 12:17:01 +0000
Message-ID: <361067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361067
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Intel Graphics seem unstable in 24.11, I'm using Intel built-in graphics (i5 10th gen).


## Steps To Reproduce

Steps to reproduce the behavior:
[plasma6-24..zip](https://github.com/user-attachments/files/17977608/plasma6-24.zip)

1. Boot `plasma6-24.05`, run `journalctl --follow`, Do Alt+TAB. See `kwin_wayland[1177]: This plugin does not support raise()`. This seems okay
2. Boot `plasma6-24.11`, run same, Do Alt+TAB. See `kwin_scene_opengl: 0x1: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)`, spams 4+ messages per seconds.


## Expected behavior

This must be not happen; I believe that there are other issues involved in addition to the above spamming issues.

## Screenshots

![image](https://github.com/user-attachments/assets/b9489247-21ce-4b24-9290-fc2d21c03aa1)

## Additional context

This seemed to be fine in 24.05, but it seems to be breaking in 24.11. For me, I suspected it's a mesa-related issue. I tried pinning the mesa version with the nixpkgs overlay, but it didn't compile.

[~Additionally, when playing `osu-lazer`, the screen glitches on that screen, which makes me think it's a graphics driver issue.~](https://github.com/NixOS/nixpkgs/issues/361067#issuecomment-2514275388)

Also, tried plasma5 on nixos 24.11, there is no spam message though, just in case.

Update 1: I'm rebuilding by going through every commit. I expect this to take a long time because packages in dependencies are also rebuilt.
Update 2: Unable to build right now, having build issue due to WSL

### Plasma Information
- NixOS 24.05: 
[info-24.05.txt](https://github.com/user-attachments/files/17977756/info-24.05.txt)

- NixOS 24.11 (my own profile, not configuration above):
[info-24.11.txt](https://github.com/user-attachments/files/17977764/info-24.11.txt)


## Metadata
My main configuration just in case:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241128.c71ad5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/bm4ga8rzxqcydd16i39admpjwc01x94a-source`
```

## Notify maintainers
Not sure whose to mention, I'm starting to mention mesa maintainers first: @K900 @vcunat 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361067
