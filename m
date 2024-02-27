From: "rasmus-kirk" <rasmus-kirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Transmission: Setting `services.transmission.home` results in error
Date: Tue, 27 Feb 2024 17:00:01 +0000
Message-ID: <291883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291883
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Setting the `services.transmission.home` option results in error an error complaining that the path you set does not contain `.config/transmission-daemon`

### Steps To Reproduce
Set the `services.transmission.home` option to a directory that does not contain `.config/transmission-daemon`

### Expected behavior
I would expect the service to create the directory and set permissions using `systemd.tmpfiles.rules` or something similar as is what seems to be done in the service module for other directories.

### Notify maintainers

@julm

### Tempoary fix for readers

Set the following option to your config:

```nix
      systemd.tmpfiles.rules = [
        "d /path/to/set/transmission/home/.config/transmission-daemon 0700 transmission root - -"
      ];
```

Or simply create and set permissions of the directory statefully.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291883
