From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/backport: only trigger on backport labels
Date: Sun, 04 May 2025 15:08:16 +0000
Message-ID: <404132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404132
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backport job was previously triggered on any label activity, i.e. when the backport label was already set and a new label added, the backport would have been triggered again. (Example: #402332, where I tested that)

That's because `github.event_name` is actually "pull_request_target" in this case, not "closed" or "labeled" (the event's types). Thus, this part of the condition was always true.

This also means that the second part, the startsWith, was never evaluated. It had its arguments flipped and would have always been false.

This was introduced in #126825, but has never really worked as intended. @zowoq already mentioned this in https://github.com/NixOS/nixpkgs/pull/126825#issuecomment-1193917599

Resolves #199556

Relevant docs:
- https://docs.github.com/en/webhooks/webhook-events-and-payloads?actionType=labeled#pull_request
- https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/evaluate-expressions-in-workflows-and-actions#startswith

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404132
base-commit: d7015abbdfd05fe26d7eb2dde7266321e2b1747f
