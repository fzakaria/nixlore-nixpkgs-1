From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenGL GLX extension not supported by display (Steam does not launch) (gpu issues)
Date: Sat, 07 Sep 2024 22:54:45 +0000
Message-ID: <340397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340397
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

The OpenGL GLX extension is not active, leading to periodic crashes of my KDE desktop, steam not working (flatpak or nix enabled), and me having issues as a application developer about GPU access (likely related to OpenGL GLX)

**PLEASE READ:**
I have enabled:
```
  hardware.graphics.enable32Bit = true;
  hardware.pulseaudio.support32Bit = true;
  programs.steam.enable = true
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Ensure you are nixos-unstable
2. (possible relation) be on beta drivers
3. (possible relation) if it works, try x11 plasma,

Note, I cannot downgrade my drivers because the driver does not seem to be the issue, also its the only drivers that brings back x11 plasma support whereas wayland never worked

### Expected behavior
A clear and concise description of what you expected to happen.

Plasma should not routinely crash

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

I have a acer predator laptop, with a 3070 mobile dgpu, and a igpu, I have both added as videoDrivers and I tried running in hybrid or dgpu only mode. Still same issue.
```
[2024-09-08 10:43:24] Verifying installation...
[2024-09-08 10:43:24] Performing checksum verification of executable files
[2024-09-08 10:43:26] Verification complete
UpdateUI: skip show logo
Steam logging initialized: directory: /home/spiderunderurbed/.local/share/Steam/logs

OpenGL GLX extension not supported by display
OpenGL GLX extension not supported by displaysrc/steamUI/spewmanager.cpp (184) : Assertion Failed: Error: OpenGL GLX extension not supported by display
src/steamUI/spewmanager.cpp (184) : Assertion Failed: Error: OpenGL GLX extension not supported by display
09/08 10:43:27 Init: Installing breakpad exception handler for appid(steam)/version(1721173382)/tid(7556)
assert_20240908104327_7.dmp[7598]: Uploading dump (out-of-process)
/tmp/dumps/assert_20240908104327_7.dmp
```
https://pastebin.com/GXd6mGK0
```
warning: `bevy-test` (bin "bevy-test") generated 4 warnings (run `cargo fix --bin "bevy-test"` to apply 1 suggestion)
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 31.71s
     Running `target/debug/bevy-test`
2024-09-07T22:53:10.485010Z  INFO bevy_winit::system: Creating new window "App" (0v0)
2024-09-07T22:53:10.485909Z  INFO log: Guessed window scale factor: 1    
Xlib:  extension "GLX" missing on display ":0".
Xlib:  extension "GLX" missing on display ":0".
Segmentation fault (core dumped)
```
^ any application that utilizes OpenGL GLX has issues

I might comment more logs

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7-zen1, NixOS, 24.11 (Vicuna), 24.11.20240904.ad416d0`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown setting 'access-token'
 - version: `nix-env (Nix) 2.18.5`
warning: unknown setting 'access-token'
 - channels(root): `"nix-ld, nixos-21.11"`
 - nixpkgs: `/nix/store/6inj491lsap4ia7mmvn2gbh53jb27zq0-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340397
