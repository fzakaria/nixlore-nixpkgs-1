From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Mon, 07 Jul 2025 17:06:58 +0000
Message-ID: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

### situation

* The nixpkgs repo is huge in size, be it commits (800k), branches (~200), or plain numbers (48k files, 33k dirs)
* so when cloning, fetching it normally; this reflects in the number of git objects being >6 Million 😲 , and size of `.git/` (more precisely: `.git/objects/`) being a whopping 4.7 GiB as faced by
  - @ gwennlbh at https://github.com/NixOS/nixpkgs/pull/410292#issuecomment-2909601931 and
  - me at https://github.com/NixOS/nixpkgs/pull/421273#issuecomment-3019586611)*

this:
* stalls various git operations like `git fetch`, `git [gc] --auto`
* various git frontends like `lazygit` spend long time just to show the details
* consumes the disk space, network bandwidth, and time.
  a contributor may be physically or economically constrained on any of these factors.
* worst of all,  when doing experimentation in local (i.e. lots of rebases, commit renames, stashes etc), so many git objects or stale branches _seem to increase_ the risk of breaking the connectivity of git objects (as checked with `git [fsck]`).  in which case most all git operations seize to function

### problem

the nix docs do not acknowledge this huge size, and continue to use the plain commands, ignoring the available mechanisms in vanilla `git` cli to address this situation.

though i agree that the simpler commands are, well, simple and less prone to errors in _most_ cases and nixpkgs is not the place to teach about git,

... but even those contributors pretty familiar with git may not be have experience of dealing with such large repos and the problems plain command bring.  so, having a small section about it shouldn't be a problem once the documentation flow is figured out.

### solution situation

* earlier i thought that just modifying the [CONTRIBUTING.md](../blob/master/CONTRIBUTING.md) and [pkgs/README.md](../blob/master/pkgs/README.md) would suffice

* but searching with `git (clone|fetch|remote)` in `**/*.md` files in vscodium i could see following files relevant to this problem: (manually pretty-printed as a tree; along with some other irrelevant file matches)

    ```console
    $ git status --short
       nixpkgs/
       ├── nixos/doc/manual/
     M │   ├── configuration/adding-custom-packages.section.md
     M │   ├── development/sources.chapter.md
     M │   └── installation/building-nixos.chapter.md
     M ├── pkgs/README.md
     M └── CONTRIBUTING.md
    ```
    <!--
    ```console
    $ git status --short 
     M CONTRIBUTING.md
     M nixos/doc/manual/configuration/adding-custom-packages.section.md
     M nixos/doc/manual/development/sources.chapter.md
     M nixos/doc/manual/installation/building-nixos.chapter.md
     M pkgs/README.md
    ```
    -->

    these seem irrelevant:
    ```
    nixpkgs/
    ├── doc/languages-frameworks/{crystal,rust}.section.md
    ├── nixos/doc/manual/installation/release-notes/...
    ├── nixos/modules/services/misc/forgejo.md
    └── pkgs/by-name/sa/sage/README.md
    ```
### solution proposal

[remote add]: https://git-scm.com/docs/git-remote#Documentation/git-remote.txt-add "Git - git-remote Documentation"
[remote set-branches]: https://git-scm.com/docs/git-remote#Documentation/git-remote.txt-set-branches "Git - git-remote Documentation"

[single-branch]: https://git-scm.com/docs/git-clone#Documentation/git-clone.txt---no-single-branch "Git - git-clone Documentation"

[git-clone filter-spec]: https://git-scm.com/docs/git-clone#Documentation/git-clone.txt---filterfilter-spec "Git - git-clone Documentation"
[git-rev-list filter-spec]: https://git-scm.com/docs/git-rev-list#Documentation/git-rev-list.txt---filterfilter-spec "Git - git-rev-list Documentation"

[fetch-depth]: https://git-scm.com/docs/git-fetch#Documentation/git-fetch.txt---depthdepth "Git - git-fetch Documentation"
[tracked-branches]: https://git-scm.com/docs/git-fetch#_configured_remote_tracking_branches "Git - git-fetch Documentation"
[pruning]: https://git-scm.com/docs/git-fetch#_pruning "Git - git-fetch Documentation"
[-]: <> ""
[gc]: https://git-scm.com/docs/git-gc "Git - git-gc Documentation"
[fsck]: https://git-scm.com/docs/git-fsck#Documentation/git-fsck.txt---name-objects "Git - git-fsck Documentation"

so to maintain "Don't Repeat Yourself" principle, the only way seems to be:
* to create a small section (NOT full blown guide) addressing this situation with nixpkgs, and `.git/`
* how to configure [filters][git-clone filter-spec], [tracked-branches], and [pruning]; i.e. what flags to specify with which commands like:
    - `clone --branch master --[single-branch] --[filter=blob:none][git-rev-list filter-spec] \[--depth 1] ...`
    - `[remote add] origin --track <my-branch> ...`
    - `[remote set-branches] origin <my-branch> ...`
    - `fetch --depth 1`
    - `fetch --depth \<number-of-my-commits-in-github-fork>`
* how to deal with lack of such nuances in git ui fronends (`lazygit`, `vscodium`, IDEs, etc): _"do not perform the remote & downloading related operations using them i.e. use git cli & disable auto-fetching in them."_
* under what situations these [shallow `--depth` things][fetch-depth] are
  - safe (new package, low activity packages),
  - probably unsafe (existing high activity packages, documentations, etc)
  - probably dangerous (in case of known conflicts)???

### Proposed solution
```markdown

```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423262
