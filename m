From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 2.5.0 to 3.0.0
Date: Mon, 27 May 2024 11:42:55 +0000
Message-ID: <315066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315066
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 2.5.0 to 3.0.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v3.0.0</h2>
<h2>Changed</h2>

- [Breaking] Use merge method to cherry-pick by default by `@​korthout` <https://github.com/korthout> in korthout/backport-action#420 <https://redirect.github.com/korthout/backport-action/pull/420>

This release changes the default behavior of the action to determine which commits are cherry-picked. While this behavior change doesn't necessarily require changes to your workflow, it warrants a major version bump.
Previously, the action cherry-picked the commits from the pull request. Specifically, those reachable from the pull request's head and not reachable from the pull request's base.
From now on, the action cherry-picks the commits based on the method used to merge the pull request by default.

- For &quot;Squash and merge&quot;, the action cherry-picks the squashed commit.
- For &quot;Rebase and merge&quot;, the action cherry-picks the rebased commits.
- For &quot;Merged as a merge commit&quot;, the action cherry-picks the commits from the pull request.

If you previously used the experimental `detect_merge_method` input, we suggest you remove it from your workflow. This experimental input has been deprecated and replaced by the `cherry_picking` <https://github.com/korthout/backport-action?tab=readme-ov-file#cherry_picking> input.
If you want to return to the previous behavior, you can set the `cherry_picking` <https://github.com/korthout/backport-action?tab=readme-ov-file#cherry_picking> input to `pull_request_head`.
This behavior was previously available via the experimental `detect_merge_method` input, introduced in korthout/backport-action#399 <https://redirect.github.com/korthout/backport-action/pull/399>. Special thanks go out to `@​jschmid1` <https://github.com/jschmid1> for contributing this feature.
<h2>Added</h2>
This release also adds two new experimental features. Special shoutouts to `@​tasso94` <https://github.com/tasso94> and `@​vermz99` <https://github.com/vermz99> for contributing these!

- Allow backporting to a downstream repository by `@​tasso94` <https://github.com/tasso94> in korthout/backport-action#405 <https://redirect.github.com/korthout/backport-action/pull/405>

With the experimental `downstream_repo` <https://github.com/korthout/backport-action?tab=readme-ov-file#downstream_repo> and `downstream_owner` <https://github.com/korthout/backport-action?tab=readme-ov-file#downstream_owner> inputs, you can backport to a repository other than where the workflow runs. For example, when you use a fork to maintain the previously released versions. You can also see this as backporting to a remote repository, but we felt it was better described as backporting to a downstream repository. The default behavior remains that the action always backports to the repository in which the workflow runs.

- Add `conflict_resolution` input by `@​vermz99` <https://github.com/vermz99> in korthout/backport-action#417 <https://redirect.github.com/korthout/backport-action/pull/417>

With the experimental `conflict_resolution` <https://github.com/korthout/backport-action?tab=readme-ov-file#conflict_resolution> input, you can now change how the action will handle conflicts during cherry-picking. Set it to `draft_commit_conflicts` to create a draft pull request with the first conflict encountered committed to reduce some of the manual efforts in backporting. The default behavior stays like before and can be configured explicitly as `fail`. In that case, the backport fails when the cherry-pick encounters a conflict.
<h2>Updated Dependencies</h2>

- build(deps): bump undici from 5.28.3 to 5.28.4 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#418 <https://redirect.github.com/korthout/backport-action/pull/418>
- build(deps): bump dedent from 1.5.1 to 1.5.3 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#419 <https://redirect.github.com/korthout/backport-action/pull/419>

<h2>New Contributors</h2>

- `@​tasso94` <https://github.com/tasso94> made their first contribution in korthout/backport-action#405 <https://redirect.github.com/korthout/backport-action/pull/405>
- `@​vermz99` <https://github.com/vermz99> made their first contribution in korthout/backport-action#417 <https://redirect.github.com/korthout/backport-action/pull/417>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v2.5.0...v3.0.0 <https://github.com/korthout/backport-action/compare/v2.5.0...v3.0.0>
</blockquote>

Commits

- `7e7cb19` <https://github.com/korthout/backport-action/commit/7e7cb1977d64d20339e8fdec12c0a1a065371de7> dist: release 3.0.0
- `5ff61e2` <https://github.com/korthout/backport-action/commit/5ff61e2a4ef0b1622f968587c9a7ca727b493cfb> Merge pull request #420 <https://redirect.github.com/korthout/backport-action/issues/420> from korthout/korthout-elevate-detect-merge-method-input
- `54c4bc6` <https://github.com/korthout/backport-action/commit/54c4bc6f55dd9c72655c0260b10f6bd90da1f2b7> dist: bump major version to v3
- `206c831` <https://github.com/korthout/backport-action/commit/206c8313707874faf344362a5ef70f433928d1fa> dist: build new version
- `79c8bf7` <https://github.com/korthout/backport-action/commit/79c8bf770142d62bb43fdd83d12f3e9b799c28e5> docs: remove deprecated detect_merge_method input
- `0d9e567` <https://github.com/korthout/backport-action/commit/0d9e56705b93ca27bcf01514f68ddc7f82ba4abf> feat: deprecate experimental detect_merge_method
- `f63ddf8` <https://github.com/korthout/backport-action/commit/f63ddf8c948929bdaf44d0f0375c29e60f7860e6> breaking: change default cherry-picked commits
- `a9da7bc` <https://github.com/korthout/backport-action/commit/a9da7bca50ebd6a739d318b6b0ae8cbaef731bad> docs: clarify how commits are cherry-picked
- `a3c2461` <https://github.com/korthout/backport-action/commit/a3c24611eba2eeafccb9fc6eb4355137931b6067> feat: introduce cherry_picking input
- `8e95300` <https://github.com/korthout/backport-action/commit/8e95300cb7fb0b4e3cbb6e09eadae1a264b61030> Merge pull request #417 <https://redirect.github.com/korthout/backport-action/issues/417> from vermz99/main
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/ef20d86abccbac3ee3a73cb2efbdc06344c390e5...7e7cb1977d64d20339e8fdec12c0a1a065371de7>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=2.5.0&new-version=3.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

You can trigger a rebase of this PR by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot merge` will merge this PR after your CI passes on it
- `@dependabot squash and merge` will squash and merge this PR after your CI passes on it
- `@dependabot cancel merge` will cancel a previously requested merge and block automerging
- `@dependabot reopen` will reopen this PR if it is closed
- `@dependabot close` will close this PR and stop Dependabot recreating it. You can achieve the same result by closing it manually
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

> **Note**
> Automatic rebases have been disabled on this pull request as it has been open for over 30 days.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315066
base-commit: baf1c6e1a4aac1619a77336a3af65552fee3b01f
