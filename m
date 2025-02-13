From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move `lib` to a separate repository
Date: Thu, 13 Feb 2025 21:31:57 +0000
Message-ID: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Important]
> This is a long thread, so before making a comment, please read the full proposal and discussion, and only post what hasn't been brought up before. Thanks!


I've previously suggested this [on Discourse](https://discourse.nixos.org/t/monorepos-dont-map-to-our-social-structure/44162/12) (and again [here](https://discourse.nixos.org/t/any-interest-in-separating-out-nixpkgs-lib-into-its-own-repo-flake/39374/4)), which has garnered a surprising number of likes, so let's consider this! Here's a first draft proposal to discuss

## Motivation

`lib` (note: not everything, see the plan below) is arguably the most independent part of Nixpkgs, it has effectively no dependency on anything other than itself (and Nix) and virtually no PRs touch both `lib` and non-`lib` (which is also in the [lib PR guidelines](https://github.com/NixOS/nixpkgs/tree/master/lib#pr-guidelines)).
 
- The vast majority of Nixpkgs issues and PRs are unrelated to `lib`, which makes `lib` development hard to track. Yes there's [a label](https://github.com/NixOS/nixpkgs/pulls?q=%226.topic%3A+lib%22), but e.g. people can't just watch the entire repo.
  - Also, the label can't be applied to issues automatically.
- Having a separate repo allows more granular repo permissions (though for the start let's keep the status quo)
- A separate repo allows avoiding the dependency on the rest of Nixpkgs for those who don't need it.
  - Although this point is kind of moot, because https://github.com/nix-community/nixpkgs.lib exists, which could be made official as an alternative
- With a separate repo, it's impossible for `lib` to depend on Nixpkgs, this encourages stabilisation of interfaces between them and untangles any messy dependencies between them.
- With a separate repo, CI becomes less messy/more efficient, no need to evaluate all of Nixpkgs for `lib` changes, and the other way around too.
- With a separate repo it's easier to contribute: Less code to navigate, can have a more specific PR and issue template, a more specific `CONTRIBUTING.md`/`README.md`, etc.

## Plan

- Figure out which parts of `lib` should stay in Nixpkgs, off the top of my head at least the systems stuff and maintainers (could also consider moving that to a different repo at some point, but that's orthogonal). Refactor Nixpkgs so that the `lib` directory is ready to be moved.
- Set up CI to automatically mirror the new repo to Nixpkgs' `lib` directory (Nixpkgs is very self-contained right now, and while this could be changed, it's very tricky, maybe controversial and not necessary for now if we just mirror)
  - We need CI to do the syncing, I've done [some testing](https://github.com/Infinisil-s-Test-Organization/subtree-source) with automated `git subtree` mirroring before
  - We need CI in Nixpkgs to tell people to PR to the new repo instead
- Give all Nixpkgs committers write access (we could also consider limiting this to more specific maintainers, but that's orthogonal and more controversial, so let's maintain the status quo for now)
- Extract the `lib`-specific CI actions to the new repo, this should include at least part of the Nixpkgs manual build, which builds docs for `lib`, but also some others
- Move the [option types docs](https://nixos.org/manual/nixos/stable/#sec-option-types) out of the NixOS manual (this should've been done a while ago, but this change forces us to!)
- Deprecate https://github.com/nix-community/nixpkgs.lib, or alternatively consider whether it can be reused as the source of truth. Could also look at that to get inspiration for the mirroring CI
- Inform all the existing `lib` PRs that they should be moved to the new repo now, or do it automatically (probably not worth it, not many `lib` PRs are actively being worked on)

I've also done a successful split of a Nixpkgs component into a separate repository before with [nixpkgs-vet](https://github.com/NixOS/nixpkgs-vet) (previously known as nixpkgs-check-by-name), so we can reuse some of that knowledge. I think @willbush and @philiptaron can also attest the benefits of a separate repo :)

---

Let's get some general consensus on whether we should do this. If we do agree, somebody will have to lead this effort, which might as well be me (as always, probably sponsored by [Tweag](https://www.tweag.io/)/[Modus Create](https://moduscreate.com/) and [Antithesis](https://antithesis.com/)! ✨) :)

Ping @roberth @hsjobeki @adisbladis @Profpatsch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381862
