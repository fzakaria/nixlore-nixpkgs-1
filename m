From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: Rename with nested attr paths
Date: Fri, 29 Nov 2024 13:01:21 +0000
Message-ID: <360121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360121
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick PoC for https://github.com/NixOS/nixpkgs/pull/359668, allows

```nix
imports = [
  (mkRenamedOptionModule
    { services.prometheus.xmpp-alerts.configuration = null; }
    { services.prometheus.xmpp-alerts.settings = null; }
  )
]
```

without double-conversions.

Ping @Atemu

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/360121
base-commit: 56e97be9b032807bc7093d3ba3ca190a42327aa5
