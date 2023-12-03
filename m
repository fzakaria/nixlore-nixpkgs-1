From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: fwupd-refresh doesn't wait for network
Date: Sun, 03 Dec 2023 09:54:35 +0000
Message-ID: <271834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271834
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Occasionally, on waking my computer from suspend, the `fwupd-refresh` systemd service fails with the following error:

```
failed to download file: Could not resolve host: cdn.fwupd.org
```

~Maybe it's as simple as adding a dependency on `network-online.target`, but I don't know if that behaves correctly on wake.~ The unit already has that.

### Steps To Reproduce

Not 100% reproducible. Suspend your computer for long enough for the `fwupd-refresh.timer` to go off, then wake it up.

### Notify maintainers

@peterhoeg https://github.com/NixOS/nixpkgs/pull/261993

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271834
