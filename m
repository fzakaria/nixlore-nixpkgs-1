From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/check-by-name: Skip instead of canceling on conflicts
Date: Fri, 26 Apr 2024 21:12:24 +0000
Message-ID: <307062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307062
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This avoids sending emails when there's merge conflicts. The check will appear to be green, but it doesn't matter since the PR can't be merged anyways. Thanks for pointing this out @FedericoSchonborn :)

I admit I'm only fixing the `check-by-name` action that I've been maintaining, but the same fix should be applicable to the others (all the ones that have `pull_request_target`). Edit: Actually no, the others don't have that super fancy mergability check, will be harder to adapt without that.

The implementation is a bit hacky (though it also removes a previous hack). Unfortunately there's no better way to do that right now: https://github.com/actions/runner/issues/662

I've tested this to work correctly in
- https://github.com/tweag/nixpkgs/pull/93

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/307062
base-commit: b0c0fba855b854e15619d4c59f7c9d3e29459c4b
