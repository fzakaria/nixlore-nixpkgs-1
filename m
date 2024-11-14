From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Thu, 14 Nov 2024 22:50:17 +0000
Message-ID: <356023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR primarily introduces a new GitHub Action workflow to effectively do a full Hydra evaluation for every PR, paving the way towards relieving ofborg of its evaluation duty. This is motivated by https://discourse.nixos.org/t/infrastructure-announcement-the-future-of-ofborg-your-help-needed/56025, see also https://github.com/NixOS/nixpkgs/issues/355847.

To make this as efficient as possible, 4 workflow jobs are spawned in parallel (one for each supported system, as originally experimented by @Mic92 in https://github.com/NixOS/nixpkgs/pull/352808), while each job makes full use of its 4 cores and 16GB of memory (based off amjoseph's idea in https://github.com/NixOS/nixpkgs/pull/269403 and initial work in https://github.com/NixOS/nixpkgs/pull/269356).

I've also implemented it in a way that limits maximum memory usage as Nixpkgs grows. CI will only take _longer_ to finish, instead of OOMing. Currently it takes about 5 minutes, check out [this test run](https://github.com/tweag/nixpkgs/actions/runs/11927279742?pr=99).

Note that ofborg does more than just evaluate Nixpkgs, but this PR can be used as a base to also implement output path comparisons to assign labels based on changed paths, to request appropriate maintainers, and do evaluation time comparisons.

Ping @philiptaron @Mic92 @Erethon @balsoft @JohnRTitor @a-kenji

## Things done
- [x] Tested a successful evaluation: https://github.com/tweag/nixpkgs/actions/runs/11927279742?pr=99
- [x] Tested a failed evaluation: https://github.com/tweag/nixpkgs/actions/runs/11927816023/job/33243842672?pr=99

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/356023
base-commit: f17c1d575af7d0d791dc3adbb29c4c85c5ea916c
