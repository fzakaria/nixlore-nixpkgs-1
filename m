From: "ninjack-dev" <ninjack-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_oh-my-posh_24.11.4_=E2=86=92_25.21.0?=
Date: Sat, 03 May 2025 23:17:26 +0000
Message-ID: <404020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404020
X-GitHub-Login: ninjack-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

oh-my-posh

### Upstream version

25.21.0

### Nixpkgs version

24.11.4

### Changelog

https://github.com/JanDeDobbeleer/oh-my-posh/releases/tag/v25.21.0

### Additional context

The following changes can be made to ensure a working build:
- The [`segments/upgrade_test.go` test](https://github.com/JanDeDobbeleer/oh-my-posh/blob/main/src/segments/upgrade_test.go) fails; I'm guessing that it has to do with requiring an internet connection. Removing it in  the `postPatch` along with the other tests listed in that attribute fixes the build. This was first mentioned in #370088, and should allow the `updateScript` to work again.
- Completions were removed in [25.0.0](https://github.com/JanDeDobbeleer/oh-my-posh/releases/tag/v25.0.0), so removing the `installShellCompletion` call is required, as the `oh-my-posh completions <shell>` command fails.
- `vendorHash` must be updated

I'm happy to make a PR if requested.

### Notify maintainers

@lucperkins
@urandom
---
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404020
