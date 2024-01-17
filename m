From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI for commit title guidelines adherence
Date: Wed, 17 Jan 2024 15:30:15 +0000
Message-ID: <281573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281573
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Lots of new contributors (and even some old hands) create commit titles that do not conform with [our standards](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).

We should have a CI check for that which explains how to do it correctly on failure such that reviewers don't have to.

Some loose check requirements off the top of my head:

- Starts with lower case
- Starts with `<component>: `
  - Commits touching `nixos` should be `nixos/<module>: `
  - Commits touching `lib` should be `lib.<something>: `
  - Commits touching a package in `pkgs/by-name/pk/pkg/` should be `<pkg>: `
  - Commits touching a package *not* in `pkgs/by-name/` should be `<something>: `
  - Commits touching `doc` should be `doc: `
- Commits touching multiple areas or sub-areas may conform with any one of the areas they're touching
- Exceptional "components" that are always valid: `tree-wide: `
- Lower case after `:`
- Ability to name multiple components using commas (`pkg1, pkg2: fix foo`)
- No notifications in draft PRs (to keep the ability for quicker prototyping)
- No notifications for `fixup!` `squash!` etc. commit titles to keep the ability to use the GH "commit suggestion" feature (though merge should ideally be blocked if any of these are still present)

(Please comment with more if there's something I hadn't considered.)

There are valid commit titles which do not start with `<component>: ` but they're very rare IME. I can only think of release related commits off the top of my head.
In those cases, I think it'd be fine to simply merge despite CI. The worst thing that happens is that the person gets a github notification about a failed CI check which I think is acceptable given how rare it should be.
Please comment if there are cases more common than that which require non-conformant commit titles.

Another thing we could automate here is checks against merging master into the PR branch rather than rebasing (disabled if source is staging-next).

cc people who might like this idea: @piegamesde @infinisil @zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281573
