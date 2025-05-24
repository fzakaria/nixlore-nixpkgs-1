From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Nixpkgs meta] Add linting for common anti-patterns in CI
Date: Sat, 24 May 2025 10:12:02 +0000
Message-ID: <410468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410468
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linting for common anti-patterns in CI would free up reviewers' time, and would standardize things. Some reviewers may not know of these or may have different opinions.

Anti-patterns to track:

- https://github.com/NixOS/nixpkgs/issues/277994
- https://github.com/NixOS/nixpkgs/issues/310373
- https://github.com/NixOS/nixpkgs/issues/208242
- missing `meta.mainProgram` (https://github.com/NixOS/nixpkgs/issues/281276, https://github.com/NixOS/nixpkgs/issues/219567)
- warning: `propagatedBuildInputs` used when `dependencies` could be used with `buildPythonPackage` and friends
- possibly finalAttrs vs rec vs let..in (https://github.com/NixOS/nixpkgs/issues/315337)
- https://github.com/NixOS/nixpkgs/issues/325892
- https://github.com/NixOS/nixpkgs/pull/260776
- https://github.com/NixOS/nixpkgs/issues/253154
- `meta.description`:
  * Don't end with punctuation (incorrect example: "System and service manager for Linux.")
  * Be capitalized (incorrect example: "system and service manager for Linux")
  * Don't start with the definite ("the") or an indefinite ("a"/"an") article (incorrect example: "A system and service manager for Linux")
  * Don't start with the package name (incorrect example: "systemd is a system and service manager for Linux")
  * Don't mention the package name (Thoughts?)
  * Don't include newlines
- [`meta.license`](https://nixos.org/manual/nixpkgs/stable/#var-meta-license) is defined, is defined from an attribute, and isn't a deprecated license
- missing `meta.maintainers`
- [`version`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- `meta.changelog`: https://github.com/NixOS/nixpkgs/issues/336454


Related: https://github.com/NixOS/nixpkgs/issues/330563

For lints, I like for even pedantic ones to be enabled by default, and prefer explicitly having "expects" in code. I feel that this pattern would fit in Nixpkgs, since it warns when the expected lints isn't there (in comparison to just allowing/ignoring lints), but also can disable the lint and specify a reason.

- https://rust-lang.github.io/rust-clippy/master/index.html#allow_attributes
- https://rust-lang.github.io/rust-clippy/master/index.html#allow_attributes_without_reason

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410468
