From: "BloodStainedCrow" <BloodStainedCrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xkb Keyboard layout fails if variant do not end including trailing comma
Date: Thu, 28 Nov 2024 11:58:10 +0000
Message-ID: <359830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359830
X-GitHub-Login: BloodStainedCrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When setting
```
services.xserver.xkb.layout = "us";
services.xserver.xkbVariant = "us-intl";
```
the build fails with:
```
The XKB keyboard definition failed to compile:
    [XKB-661] Couldn't process include statement for 'us(us-intl)'
    [XKB-769] Abandoning symbols file "(unnamed)"
    Failed to compile xkb_symbols
    Failed to compile keymap
```
If I change it to
```
services.xserver.xkb.layout = "us";
services.xserver.xkbVariant = "us-intl,";
```
the build succeeds.

## Expected behavior

I expected the trailing comma to be optional

## Additional context

The [wiki](https://wiki.nixos.org/wiki/Keyboard_Layout_Customization) includes a trailing comma. If the trailing comma being mandatory is correct, it should be mentioned on there.

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241116.057f63b`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `not found`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359830
