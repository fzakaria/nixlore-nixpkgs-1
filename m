From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Davinci-resolve-studio has required udev rules in incorrect directory
Date: Fri, 13 Dec 2024 18:48:18 +0000
Message-ID: <364991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364991
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The Davinci Resolve speed editor and other hardware require udev rules to work with Davinci Resolve Studio to set permissions on the usb/hidraw* devices correctly.

There are two problems:
1. There is no documentation that indicates that the davinci-resolve-* packages contain udev rules that need to be added.
2. The usual way of adding the rules using services.udev.packages does not work, because the .rules files are not in ${davinci-resolve-studio}/etc/udev" but in ${davinci-resolve-studio.davinci}/share/etc/udev (note different package and different path).

## Steps To Reproduce

Steps to reproduce the behavior:

1. add
```
  environment.systemPackages = with pkgs; [
    davinci-resolve-studio
  ];

 services.udev.packages = [
    davinci-resolve-studio
  ];
```
to your NixOS  configuration.
2. plug in Davinci Resolve Speed Editor via USB
3. start Davinci Resolve Studio

LEDs on Speed Editor do not turn on and speed editor does not work in Davinci Resolve.

## Expected behavior

Speed Editor works in Davinci Resolve.
/etc/udev/rules.d should contain files 99-BlackmagicDevices.rules and 99-ResolveKeyboardHID.rules.

## Additional context

## Metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux
copying path '/nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.3, NixOS, 24.11 (Vicuna), 24.11.20241207.e2605d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/sqmn1ky3k66661h32djyjvsr8l99330z-source`

## Notify maintainers

@amarshall
@jshcmpbll
@orivej

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364991
