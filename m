From: "robinkrahl" <robinkrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: nitrokey-udev-rules
Date: Mon, 28 Oct 2024 15:42:07 +0000
Message-ID: <351921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351921
X-GitHub-Login: robinkrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The udev rules for Nitrokey devices used to be part of [libnitrokey](https://github.com/Nitrokey/libnitrokey).  As libnitrokey is no longer used for new devices, the udev rules have been moved to the [nitrokey-udev-rules](https://github.com/Nitrokey/nitrokey-udev-rules) repository and are now released and versioned independent of other projects like libnitrokey, pynitrokey or Nitrokey App 2.  The rules for newer devices (currently the Nitrokey Passkey) are only available in nitrokey-udev-rules.

In nixpkgs, there used to be a [nitrokey-udev-rules](https://github.com/NixOS/nixpkgs/blob/71d37d8535798cfec0311815bb34fc098e77855e/pkgs/tools/security/nitrokey-app/udev-rules.nix) package that contained the udev rules from libnitrokey and could be enabled with the [`hardware/nitrokey.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/nitrokey.nix) module.  It was [removed](https://github.com/NixOS/nixpkgs/commit/771d39638bc45280dadabdbf2734024b5843681e) and replaced by libnitrokey as part of https://github.com/NixOS/nixpkgs/pull/223242.

I propose to re-introduce the nitrokey-udev-rules package and use it in the `hardware/nitrokey.nix` module.  As far as I understand, it would not be a dependency of libnitrokey or related packages because the udev rules are only enabled if they are added to `services.udev.packages` (typically via the `hardware/nitrokey.nix` module).

Before creating the package, I wanted to ask you, @999eagle @frogamic @panicgh @raitobezarius, the current maintainers of the Nitrokey-related packages, if this approach makes sense or if there is a better way to provide the udev rules.

**Metadata**

* homepage URL:
* source URL: https://github.com/Nitrokey/nitrokey-udev-rules
* license: CC0-1.0
* platforms: Linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351921
