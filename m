From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] workflows/editorconfig.editorconfig-checker: 2.4.0 -> 3.2.0
Date: Wed, 07 May 2025 17:00:15 +0000
Message-ID: <404980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404980
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a pinned nixpkgs revision for all our CI tools, but we're not making use of it for editorconfig-checker. Instead, it has it's own, unmaintained, pin.

Let's fix that. On the way, we're upgrading the tool to 3.2.1, which requires adjusting our .editorconfig file slightly to ignore auto-generated package-lock.json files.

But before I even got there, I fixed the existing editorconfig violations. Since the CI job is only checking the changed files for each PR, it didn't complain about what was there / sneaked in over time. This is now cleaned up.

I wondered whether we should run `editorconfig-checker` on all files in CI instead, but it's a node-based tool and rather slow. It takes around 90s on my machine to run through all of nixpkgs. I also looked into an alternative tool in [eclint](https://gitlab.com/greut/eclint), which is written in Go and much faster - but that's not ready for us feature-wise, yet.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404980
base-commit: cc4eb12f0a61e1c485d1a731e896e93a00279ad7
