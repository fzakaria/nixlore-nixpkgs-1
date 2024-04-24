From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposal: `## devspec` for machine readable development/maintenance metadata
Date: Wed, 24 Apr 2024 11:52:46 +0000
Message-ID: <306506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306506
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Is your feature request related to a problem? Please describe.**

- OfBorg doesn't always know what to test, especially when the file isn't a package definition.
- Users often don't know how to test changes in a given file (if it's not a package, where we have the `tests` attribute).
- A template for adding this info to a file would be helpful even if not machine-readable:
   - Fewer thoughts required for each comment.
   - Users and contributors can recognize it and create a habit.
     - Suitable for quick "find in file" navigation.
   - Consistency is good.
- Highly reused modules currently have a maintenance problem because testing all use cases is somewhat difficult. Nixpkgs maintainers do not want to reverse engineer a test protocol, and shouldn't have to.

**Describe the solution you'd like**

- A standard format
- A machine readable format
- If it's a package, just keep using the `tests` attribute and such. A `meta` attribute for docs could be helpful, but out of scope for this discussion. I'm specifically trying to solve a problem for non-package files.

_Draft_

Example:
```nix
## devspec
# documentation:
#   - ../doc/foo-bar.md
# tests:
#   - /pkgs/tests/foo/bar.nix
# test-commands:
#   - nix-build -A tests.foo.bar
#   - nix-build -A nixosTests.foo-bar
# maintainers:
#   - alice
#   - bob
# ---
```

- `## devspec` marks this as a standard header that must be parseable
  - `#`-style comment because it's about the implementation; not the interface, like documentation comments (`/** */`)
  - `##` is a bit like the `**` in `/**`, marking that it's more significant somehow.
  - `devspec` is "grep-able", e.g. 6 or 7 keypresses while already editing the file
  - `devspec` is searchable in issue tracker, documentation, etc
- The lines after are `s/^# /  /` and parsed as yaml, until `# ---` is encountered or a line that doesn't start with `#`

Then any tooling can use the info. Standard fields:
- **`documentation`**: list of paths and/or URLs that must be maintained
- **`tests`**: list of paths that have tests that check the current file
- **`test-commands`**: how to run the tests. This attribute can perhaps also be specified in the `tests` files instead. These are meant to be Nix CLI  compatible, but tooling is allowed to parse the commands. Test files should contain collections of tests that are fast enough, or taking the `test-commands` from the `tests` files would be a problem. Factoring large suites into multiple files seems like a good idea anyway.
- **`maintainers`**: people to ping, somewhat like CODEOWNERS, but controlled by us and without the mass ping problem

All paths are "relative URLs" (which include paths) that are resolved relative to the [`base directory`](https://nixos.org/manual/nix/unstable/glossary#gloss-base-directory), but `/` refers to the root of the project (ie Nixpkgs) instead of the system root.

Implementation steps:
- [ ] Refine this spec while writing one or two parsers
- [ ] Add support in ofborg
  - Enumerate files that have changed
  - Parse the devspec in all files that have changed. Fail if invalid
  - Implement a heuristic that avoids running all tests on tree-wide changes. E.g. limit number of `test-commands`
  - Add jobs and commit status(es)
- [ ] Add spec and user docs in Nixpkgs manual


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306506
