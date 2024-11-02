From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP: fix tests with internal dependencies
Date: Sat, 02 Nov 2024 14:19:44 +0000
Message-ID: <353135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353135
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

See for instance https://github.com/NixOS/nixpkgs/pull/352945/commits/11c20b26cccb3dd1c1d2326fca70bc9859e01a99: the tests fail because `soap.so` needs symbols from `ext-session`/`session.so`, but this is not available while running `make test` against the extension.

At runtime this works fine because both extensions are loaded.

I'd still like to be able to execute the tests, i.e. we need to make sure that dependant extensions are also loaded on tests.

It may also be worth checking if we can revert https://github.com/NixOS/nixpkgs/pull/146488/commits/cede244af9bbda364b2f27892984d78923d5a6ed the same way.

### Notify maintainers

cc @NixOS/php

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353135
