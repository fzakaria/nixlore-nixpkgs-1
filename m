From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow multiple instances of restic prometheus exporter
Date: Fri, 03 Jan 2025 11:06:24 +0000
Message-ID: <370557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370557
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

One can use restic to backup to multiple repositories because `services.restic.backups` is of type `attrsOf ...`.

But then, one can only create a single instance of the restic prometheus exporter because `services.prometheus.exporters.restic` is of type `submodule`. This means we can only add prometheus metric to only repository.

I'd like to be able to monitor every instance of restic backup.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Define two or more restic backup instances.
2. There's no way to have a prometheus exporter for each.

## Expected behavior

It should be possible to have as many instances of prometheus exporters as there are restic backup jobs.

## Additional context

We must support creating multiple instances of the exporter, instead of for example making the repository field a `listOf` option, because the upstream package wants it that way https://github.com/ngosang/restic-exporter/issues/26

I intend to create a PR for this myself.

## Notify maintainers

@MinerSebas @Maroka-chan 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370557
