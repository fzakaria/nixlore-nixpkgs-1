From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libuv: disable thread_affinity test
Date: Sat, 01 Feb 2025 05:07:29 +0000
Message-ID: <378448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378448
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes NixOS/nixpkgs#378438

libuv includes a test which specifically requires thread-affinity to be unset, or else you get an error:
`# Assertion failed in test/test-thread-affinity.c on line 73: cpumask[0] && "test must be run with cpu 0 affinity"`

I assume that packages should be able to be built regardless of affinity, so this test should not be run.

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378448
base-commit: 996ffd02741fb0783cd86de4ff06ac70b878b2d7
