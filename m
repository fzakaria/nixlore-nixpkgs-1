From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: declare all state locations
Date: Wed, 13 Dec 2023 13:20:52 +0000
Message-ID: <273972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273972
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Provide options that declare where all system state is kept.
This serves a number of purposes:
- provide structured documentation
- let you query your system configuration to tell you where it thinks all your system state is kept
- let other modules use this information to provide useful functionality such as
  - backups
  - killing state in other locations (e.g. Impermanence, which would be great to support natively in NixOS)
  - if not derived directly, provide reporting on whether your backups or impermanence setup are ok

Example module config:

```nix
  config = mkMerge [
    (mkIf cfg.enable ...)
    {
      state."my-module" = {
        locations = [
          "/var/lib/my-module";
        ];
        enable = cfg.enable;
      };
      # (already exists)
      meta.maintainers = ...;
    }
  ];
```

Some discussion can be found in
- https://github.com/NixOS/nixpkgs/pull/273384#issuecomment-1851914680

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273972
