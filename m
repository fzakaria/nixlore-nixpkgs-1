From: "kamoshi" <kamoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue with ALSA when enabled via PipeWire
Date: Sun, 28 Jul 2024 09:40:14 +0000
Message-ID: <330606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330606
X-GitHub-Login: kamoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a thread where this problem was originally posted:
https://discourse.nixos.org/t/issue-after-sound-option-was-removed-in-unstable/49394

When enabling PipeWire, we can also enable ALSA support using the option `services.pipewire.alsa.enable`. However, this setting does not include sound card state persistence, potentially leading to various hardware issues.

To fix this problem, the option `hardware.alsa.enablePersistence = true;` needs to be included in the configuration.

The current NixOS Wiki lacks information about the potential problems caused by not saving sound card state when using PipeWire, which may cause confusion among users:
https://wiki.nixos.org/wiki/PipeWire

The ALSA article does mention state persistence, but the information is outdated since `sound.enable = true;` is being deprecated.
https://wiki.nixos.org/wiki/ALSA

It might be beneficial to update the Wiki documentation, add details in the option descriptions, or include the persistence option as part of `services.pipewire.alsa.enable` to prevent hardware issues and/or point users in the right direction.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330606
