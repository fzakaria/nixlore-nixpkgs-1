From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goxlr-utility desktop entry starts daemon instead of opening utility
Date: Wed, 31 Jul 2024 15:12:47 +0000
Message-ID: <331319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331319
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The goxlr-utility package changes the functionality of the desktop entry. Instead of opening the web interface, it instead starts the daemon.

### Expected behavior

The original functionality of the desktop entry should be kept, as currently, the only way to open the web interface is:

- The taskbar icon (not accessible for those not using a taskbar, though this is a rare subset :laughing:)
- Manually visiting http://localhost:14564/
- Running the goxlr-launcher command, as the desktop entry did originally

The goxlr-daemon command only starts the daemon in the background, strange for a desktop entry
Due to the nature of goxlr-utility, it makes sense to have this program start with the system in most use cases, there's also an option provided by the goxlr-utility nixos module that is enabled by default to autostart the utility

### Additional context

Here is the relevant code:
https://github.com/NixOS/nixpkgs/blob/52ec9ac3b12395ad677e8b62106f0b98c1f8569d/pkgs/tools/audio/goxlr-utility/default.nix#L53-L55

@errnoh

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331319
