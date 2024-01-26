From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python/catch_conflicts: scan $out, not sys.path
Date: Fri, 26 Jan 2024 17:47:02 +0000
Message-ID: <284067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284067
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This changes the non-legacy version of pythonCatchConflictsHook to recursively scan the output of the target derivation  as well as its propagatedBuildInputs for duplicate dependencies.

Previously, we did scan sys.path but that did turn out to be problematic as it produced false positives i.e. when build-time dependencies of hooks - such as setuptools in pythonCatchConflictsHook itself - where mistakenly flagged as duplicates; even though the are not included in the outputs of the target dervation.

As all python runtime-dependencies are currently passed via propagatedBuildInputs in nixpkgs, scanning that plus site-packages seems sufficient to catch all conflicts that matter at runtime and less likely to produce false positives.

---

## Status

DRAFT for discussion about a fix of https://github.com/NixOS/nixpkgs/issues/283695,
Please read the issue description for context.

Checked basic functionality on master, but needs further testing before I feel comfortable with a merge and the legacyHook in catch_conflicts_py2.py needs to be migrated as well, if it's still needed.

targets python-updates as quite a few rebuilds would be expected for hook change.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/284067
base-commit: 6544d7a7eb3d8914160cb51c82af870baaa6d049
