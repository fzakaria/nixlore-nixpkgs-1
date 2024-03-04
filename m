From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump peter-evans/create-pull-request from 5.0.2 to 6.0.1
Date: Mon, 04 Mar 2024 11:03:27 +0000
Message-ID: <293206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293206
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-pull-request](https://github.com/peter-evans/create-pull-request) from 5.0.2 to 6.0.1.

Release notes
*Sourced from peter-evans/create-pull-request's releases <https://github.com/peter-evans/create-pull-request/releases>.*
<blockquote>
<h2>Create Pull Request v6.0.1</h2>
⚙️ Fixes an issue <https://redirect.github.com/peter-evans/create-pull-request/issues/2790> where updating a pull request leads to the error `Cannot read properties of undefined (reading 'number')`. This was likely caused by GitHub fixing a long standing bug with an API endpoint, resulting in a breaking change.
<h2>What's Changed</h2>

- build(deps-dev): bump `@​types/jest` from 29.5.11 to 29.5.12 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2730 <https://redirect.github.com/peter-evans/create-pull-request/pull/2730>
- build(deps-dev): bump prettier from 3.2.4 to 3.2.5 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2731 <https://redirect.github.com/peter-evans/create-pull-request/pull/2731>
- build(deps-dev): bump `@​types/node` from 18.19.10 to 18.19.14 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2732 <https://redirect.github.com/peter-evans/create-pull-request/pull/2732>
- build(deps): bump peter-evans/slash-command-dispatch from 3 to 4 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2748 <https://redirect.github.com/peter-evans/create-pull-request/pull/2748>
- build(deps): bump peter-evans/create-pull-request from 5 to 6 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2747 <https://redirect.github.com/peter-evans/create-pull-request/pull/2747>
- build(deps-dev): bump `@​types/node` from 18.19.14 to 18.19.15 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2759 <https://redirect.github.com/peter-evans/create-pull-request/pull/2759>
- build(deps-dev): bump eslint-plugin-jest from 27.6.3 to 27.9.0 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2769 <https://redirect.github.com/peter-evans/create-pull-request/pull/2769>
- build(deps-dev): bump `@​types/node` from 18.19.15 to 18.19.17 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2768 <https://redirect.github.com/peter-evans/create-pull-request/pull/2768>
- build(deps-dev): bump `@​types/node` from 18.19.17 to 18.19.18 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2780 <https://redirect.github.com/peter-evans/create-pull-request/pull/2780>
- build(deps-dev): bump eslint from 8.56.0 to 8.57.0 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2781 <https://redirect.github.com/peter-evans/create-pull-request/pull/2781>
- fix: list pulls using the correct head format by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#2792 <https://redirect.github.com/peter-evans/create-pull-request/pull/2792>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v6.0.0...v6.0.1 <https://github.com/peter-evans/create-pull-request/compare/v6.0.0...v6.0.1>
<h2>Create Pull Request v6.0.0</h2>
<h2>Behaviour changes</h2>

- The default values for `author` and `committer` have changed. See &quot;What's new&quot; below for details. If you are overriding the default values you will not be affected by this change.
- On completion, the action now removes the temporary git remote configuration it adds when using `push-to-fork`. This should not affect you unless you were using the temporary configuration for some other purpose after the action completes.

<h2>What's new</h2>

- Updated runtime to Node.js 20

- The action now requires a minimum version of v2.308.0 <https://github.com/actions/runner/releases/tag/v2.308.0> for the Actions runner. Update self-hosted runners to v2.308.0 or later to ensure compatibility.

- The default value for `author` has been changed to `${{ github.actor }} &lt;${{ github.actor_id }}+${{ github.actor }}@users.noreply.github.com&gt;`. The change adds the `${{ github.actor_id }}+` prefix to the email address to align with GitHub's standard format for the author email address.
- The default value for `committer` has been changed to `github-actions[bot] &lt;41898282+github-actions[bot]@users.noreply.github.com&gt;`. This is to align with the default GitHub Actions bot user account.
- Adds input `git-token`, the Personal Access Token (PAT) <https://docs.github.com/en/github/authenticating-to-github/creating-a-personal-access-token> that the action will use for git operations. This input defaults to the value of `token`. Use this input if you would like the action to use a different token for git operations than the one used for the GitHub API.
- `push-to-fork` now supports pushing to sibling repositories in the same network.
- Previously, when using `push-to-fork`, the action did not remove temporary git remote configuration it adds during execution. This has been fixed and the configuration is now removed when the action completes.
- If the pull request body is truncated due to exceeding the maximum length, the action will now suffix the body with the message &quot;...*[Pull request body truncated]*&quot; to indicate that the body has been truncated.
- The action now uses `--unshallow` only when necessary, rather than as a default argument of `git fetch`. This should improve performance, particularly for large git repositories with extensive commit history.
- The action can now be executed on one GitHub server and create pull requests on a *different* GitHub server. Server products include GitHub hosted (github.com), GitHub Enterprise Server (GHES), and GitHub Enterprise Cloud (GHEC). For example, the action can be executed on GitHub hosted and create pull requests on a GHES or GHEC instance.

<h2>What's Changed</h2>

- Update distribution by `@​actions-bot` <https://github.com/actions-bot> in peter-evans/create-pull-request#2086 <https://redirect.github.com/peter-evans/create-pull-request/pull/2086>
- fix crazy-max/ghaction-import-gp parameters by `@​fharper` <https://github.com/fharper> in peter-evans/create-pull-request#2177 <https://redirect.github.com/peter-evans/create-pull-request/pull/2177>
- Update distribution by `@​actions-bot` <https://github.com/actions-bot> in peter-evans/create-pull-request#2364 <https://redirect.github.com/peter-evans/create-pull-request/pull/2364>
- Use checkout v4 by `@​okuramasafumi` <https://github.com/okuramasafumi> in peter-evans/create-pull-request#2521 <https://redirect.github.com/peter-evans/create-pull-request/pull/2521>
- Note about `delete-branch` by `@​dezren39` <https://github.com/dezren39> in peter-evans/create-pull-request#2631 <https://redirect.github.com/peter-evans/create-pull-request/pull/2631>
- 98 dependency updates by `@​dependabot` <https://github.com/dependabot>

<h2>New Contributors</h2>

- `@​fharper` <https://github.com/fharper> made their first contribution in peter-evans/create-pull-request#2177 <https://redirect.github.com/peter-evans/create-pull-request/pull/2177>
- `@​okuramasafumi` <https://github.com/okuramasafumi> made their first contribution in peter-evans/create-pull-request#2521 <https://redirect.github.com/peter-evans/create-pull-request/pull/2521>
- `@​dezren39` <https://github.com/dezren39> made their first contribution in peter-evans/create-pull-request#2631 <https://redirect.github.com/peter-evans/create-pull-request/pull/2631>

</blockquote>
... (truncated)

Commits

- `a4f52f8` <https://github.com/peter-evans/create-pull-request/commit/a4f52f8033a6168103c2538976c07b467e8163bc> fix: list pulls using the correct head format (#2792 <https://redirect.github.com/peter-evans/create-pull-request/issues/2792>)
- `853c071` <https://github.com/peter-evans/create-pull-request/commit/853c071bcf61c8762f57e59c1576d97418f495ad> build(deps-dev): bump eslint from 8.56.0 to 8.57.0 (#2781 <https://redirect.github.com/peter-evans/create-pull-request/issues/2781>)
- `d2c126e` <https://github.com/peter-evans/create-pull-request/commit/d2c126edc79e6a215930e9a6adc95b7686b84f78> build(deps-dev): bump `@​types/node` from 18.19.17 to 18.19.18 (#2780 <https://redirect.github.com/peter-evans/create-pull-request/issues/2780>)
- `43d39c6` <https://github.com/peter-evans/create-pull-request/commit/43d39c683601267cd565ea6bd727a4e92aa00852> build(deps-dev): bump `@​types/node` from 18.19.15 to 18.19.17 (#2768 <https://redirect.github.com/peter-evans/create-pull-request/issues/2768>)
- `5a9d206` <https://github.com/peter-evans/create-pull-request/commit/5a9d206da2b6452cd63eb84e2e5116ff3213e8cb> build(deps-dev): bump eslint-plugin-jest from 27.6.3 to 27.9.0 (#2769 <https://redirect.github.com/peter-evans/create-pull-request/issues/2769>)
- `e0743ed` <https://github.com/peter-evans/create-pull-request/commit/e0743ed96cb63913cf4be3cd1f5492df2ae1c6a4> build(deps-dev): bump `@​types/node` from 18.19.14 to 18.19.15 (#2759 <https://redirect.github.com/peter-evans/create-pull-request/issues/2759>)
- `e1529cb` <https://github.com/peter-evans/create-pull-request/commit/e1529cb8abb50dd7240e4276b5c4e705d97be7e7> build(deps): bump peter-evans/create-pull-request from 5 to 6 (#2747 <https://redirect.github.com/peter-evans/create-pull-request/issues/2747>)
- `aad52e8` <https://github.com/peter-evans/create-pull-request/commit/aad52e87e709ba797765001128cf194c946a457b> build(deps): bump peter-evans/slash-command-dispatch from 3 to 4 (#2748 <https://redirect.github.com/peter-evans/create-pull-request/issues/2748>)
- `a64ebdd` <https://github.com/peter-evans/create-pull-request/commit/a64ebdd73452502a4dd07379ce8f3640dcc0d987> build(deps-dev): bump `@​types/node` from 18.19.10 to 18.19.14 (#2732 <https://redirect.github.com/peter-evans/create-pull-request/issues/2732>)
- `51b40af` <https://github.com/peter-evans/create-pull-request/commit/51b40aff5f23f35e5211017631b0bc1d2746beab> build(deps-dev): bump prettier from 3.2.4 to 3.2.5 (#2731 <https://redirect.github.com/peter-evans/create-pull-request/issues/2731>)
- Additional commits viewable in compare view <https://github.com/peter-evans/create-pull-request/compare/153407881ec5c347639a548ade7d8ad1d6740e38...a4f52f8033a6168103c2538976c07b467e8163bc>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=peter-evans/create-pull-request&package-manager=github_actions&previous-version=5.0.2&new-version=6.0.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/293206
base-commit: cd8e7e7fbbc9a594b4fd3337ef84dd2c6454a93b
