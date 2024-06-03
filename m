From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 2.5.0 to 3.0.2
Date: Mon, 03 Jun 2024 11:08:57 +0000
Message-ID: <316876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316876
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 2.5.0 to 3.0.2.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v3.0.2</h2>
<h2>Fixed</h2>
This release fixes a small bug in the `draft_commit_conflicts` option for the experimental `conflict_resolution` <https://github.com/korthout/backport-action?tab=readme-ov-file#conflict_resolution> feature. When encountering conflicts, the backport pull request is opened in draft mode with the conflicts committed. Instructions are provided to resolve these conflicts locally, but these were incorrect. For more details see korthout/backport-action#421 <https://redirect.github.com/korthout/backport-action/issues/421>.

- Checkout draft branch instead of target in suggestion by `@​korthout` <https://github.com/korthout> in korthout/backport-action#423 <https://redirect.github.com/korthout/backport-action/pull/423>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v3.0.1...v3.0.2 <https://github.com/korthout/backport-action/compare/v3.0.1...v3.0.2>
<h2>Backport-action v3.0.1</h2>
<h2>Fixed</h2>
This release fixes a small bug in the `draft_commit_conflicts` option for the experimental `conflict_resolution` <https://github.com/korthout/backport-action?tab=readme-ov-file#conflict_resolution> feature. When encountering conflicts, the backport pull request is opened in draft mode with the conflicts committed. Instructions are provided to resolve these conflicts locally, but these were incorrect. For more details see #421 <https://redirect.github.com/korthout/backport-action/issues/421>.

- Suggest to fetch and checkout draft pr branch directly by `@​korthout` <https://github.com/korthout> in korthout/backport-action#422 <https://redirect.github.com/korthout/backport-action/pull/422>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v3.0.0...v3.0.1 <https://github.com/korthout/backport-action/compare/v3.0.0...v3.0.1>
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

</blockquote>
... (truncated)

Commits

- `bd410d3` <https://github.com/korthout/backport-action/commit/bd410d37cdcae80be6d969823ff5a225fe5c833f> dist: release 3.0.2
- `7e34d5f` <https://github.com/korthout/backport-action/commit/7e34d5f72aff0c4c49641d40296cffe18ea4ef53> dist: build new artifacts
- `9237785` <https://github.com/korthout/backport-action/commit/92377852d01e3566a8b41696ec90138d8ab40b1c> Merge pull request #423 <https://redirect.github.com/korthout/backport-action/issues/423> from korthout/korthout-fix-draft-checkout
- `8fef44e` <https://github.com/korthout/backport-action/commit/8fef44ee804a08fafc4ed6b41fff546f9ab8d73f> fix: checkout branch not target
- `f73aeb9` <https://github.com/korthout/backport-action/commit/f73aeb94244a3627ac06ddc0f8a40ac3dfaf6d4c> dist: release 3.1.0-SNAPSHOT
- `ecb5bc3` <https://github.com/korthout/backport-action/commit/ecb5bc3b38f83997a944c8d8a2adce0239e12aa6> dist: release 3.0.1
- `c7a7132` <https://github.com/korthout/backport-action/commit/c7a7132d33697feccf32ae5f287c9ceb656ebb59> dist: build new artifacts
- `da478f7` <https://github.com/korthout/backport-action/commit/da478f7d0c60b5614aaf9ea58265488c6c200bf0> Merge pull request #422 <https://redirect.github.com/korthout/backport-action/issues/422> from korthout/korthout-fix-draft-conflict-suggestions
- `863937d` <https://github.com/korthout/backport-action/commit/863937da39b397c205b7a7688930e7f148488810> fix: fetch and checkout draft pr branch directly
- `7d390fd` <https://github.com/korthout/backport-action/commit/7d390fd46ddad55c6f8c52e37bde943a4e16c5fb> dist: release 3.1.0-SNAPSHOT
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/ef20d86abccbac3ee3a73cb2efbdc06344c390e5...bd410d37cdcae80be6d969823ff5a225fe5c833f>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=2.5.0&new-version=3.0.2)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/316876
base-commit: 5a64d9a24256a28a9d6b4639845217b635fd21c2
