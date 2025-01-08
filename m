From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Wed, 08 Jan 2025 13:20:03 +0000
Message-ID: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Hi all,
Seems like there's some issue I'm having regarding hardware acceleration within wayland. After wondering why osu-lazer had such bad performance in https://github.com/NixOS/nixpkgs/pull/369925#issuecomment-2571738000, I decided to check eglinfo and was surprised to see the same issue there. Using the command `nix-shell -p virtualglLib --command "eglinfo -e"` returns the same error: `libEGL warning: egl: failed to create dri2 screen`. Is there something I'm missing in my nvidia driver configuration? You can see my nvidia nix module here: https://gitlab.com/fazzi/nixohess/-/blob/main/hosts/modules/gpu/nvidia/default.nix?ref_type=heads

## Steps To Reproduce

Steps to reproduce the behavior:

1. `NIXPKGS_ALLOW_UNFREE=1 nix-shell -p osu-lazer-bin --command "SDL_VIDEODRIVER=wayland osu\!"` (interestingly, putting sdl videodriver to x11 gets rid of those 2 errors and my fps is way way way higher.)

## Expected behavior

osu-lazer in native wayland should not fail to use hardware acceleration.

## Screenshots

below showcases osu-lazer through XWayland, reaching the FPS limit of 1000. (`NIXPKGS_ALLOW_UNFREE=1 nix-shell -p osu-lazer-bin --command "SDL_VIDEODRIVER=x11 osu\!"`)
![image](https://github.com/user-attachments/assets/ba0f333d-0ecf-4324-8aee-7415b96f7424)

below showcases osu-lazer through native wayland, where the errors are shown in the logs. The game is completely unplayable in this state.
![image](https://github.com/user-attachments/assets/c046734d-f7c0-42cc-b426-9b2eea9f570c)

## Additional context

Maybe related, but unsure, is that cemu (emulator) gives `llvmpipe` as an option for the vulkan graphics device:
![image](https://github.com/user-attachments/assets/89f55cc5-495c-40b2-bbac-92a2ccfd7e1c)

If I select it, I get a similar story to osu-lazer, with very poor performance due to software rendering. Selecting my dedicated GPU is possible in this situation though, and doing so restores full performance. On Arch Linux, the llvmpipe option isn't even shown.

This occurs on both open driver 565.77 and closed driver 550.

## Metadata
```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`
```
## Notify maintainers

my apologies if I tag the wrong people, I am assuming this is related to the nvidia drivers. @NickCao @Kiskae @edwtjo

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372135
