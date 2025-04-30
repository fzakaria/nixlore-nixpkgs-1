From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-screensaver: Display power management timeouts not triggering with xf86-video-intel Xorg driver by default
Date: Wed, 30 Apr 2025 16:21:31 +0000
Message-ID: <403100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403100
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`xfce4`'s power management options under `Settings Manager`/`Power Manager`/`Display`/`{On battery,Plugged in}`/`Display power management` do not take effect (i.e. the display does not go to sleep) under NixOS unstable 25.05 when using the (now _technically_ deprecated) `xorg.xf86videointel` driver.

### Steps to reproduce

1. Have a NixOS unstable install with Xfce on a computer with an Intel iGPU old enough for `xf86-video-intel`
2. Go to Applications menu -> Settings -> Power Manager -> Display (there's no "On battery" and "Plugged in" options on a desktop/in a VM, that's on laptops only)
3. Set "Put to sleep after" to 1 minute and "Switch off after" to 2 minutes
4. Set up a countdown (preferably on an external device) for 2 minutes, then move the mouse one last time right before/after starting it
5. Watch it do nothing and not turn off the screen even after the timer runs out

### Expected behaviour

The display should turn off/be blanked after the configured timeout period.

### Screenshots

_No response_

### Relevant log output
```console
<seemingly nothing in `journalctl`>
```
### Additional context

This works fine on two other machines, one running 24.11 and another on unstable, both of those having AMD instead, and it also seems to work fine on this device with the `modesetting` driver. However, since said driver [has _issues_](https://gitlab.freedesktop.org/xorg/xserver/-/issues/928), I'd like to use this one regardless, especially so since it worked as intended beforehand (this is a brand new install; was on Arch before and it worked fine there).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.3-zen1, NixOS, 25.05 (Warbler), 25.05.20250429.46e634b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/s8b6phy15mzjvx56vjdd1rdd8hr07qw5-source`

### Notify maintainers

@symphorien

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403100
