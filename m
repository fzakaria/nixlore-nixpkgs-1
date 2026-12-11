From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.django-cms: 5.0.6 -> 5.1.3
Date: Fri, 11 Dec 2026 15:09:01 +0000
Message-ID: <600849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600849
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update `django-cms` to 5.1.3 and pin `django-treebeard` to 5.3.1 for it.

django-cms 5.1.3 requires `django-treebeard<6`, while nixpkgs ships treebeard 7. Treebeard 7 fails django-cms at runtime because `PageManager` does not subclass `MP_NodeManager` (treebeard.E001). The pin uses the same local-override approach as the `wagtail` package.

Upstream changelog: https://github.com/django-cms/django-cms/releases/tag/5.1.3

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] `nix build .#python3Packages.django-cms`

Note: `passthru.tests.runTests` needs `djangocms-text`, which is not packaged in nixpkgs yet.

---
AI assistance disclosure: this change was prepared with OpenCode (SubQ Savant 1.4).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600849
base-commit: db0b732ebe2a5e44cdec1de4334c7fcc65dcaaa2
