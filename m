From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_gopls_0.18.1_=E2=86=92_0.19.0?=
Date: Wed, 18 Jun 2025 13:10:41 +0000
Message-ID: <417838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417838
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

gopls

### Version in unstable

0.19.0

### Version in stable

0.18.1

### Reasoning for backport

gofix got moved from gopls to gotools (see https://github.com/NixOS/nixpkgs/pull/417503#issuecomment-2979898002 and https://github.com/NixOS/nixpkgs/pull/388985#issuecomment-2983189157). The gotools update got backported to 25.05 (#417047), but the gopls version has not been, which results in a conflict when attempting to install both gopls and gotools on 25.05. With nixpkgs 36ab78dab7da2e4e27911007033713bab534187b, I get:

```
home-manager-path> error: collision between `/nix/store/0286ripm24a4dl0rq5znxfna7nssnkaq-gotools-0.34.0/bin/gofix' and `/nix/store/dyq17gi1j5ra1qrga0ny1cbhblc1lp76-gopls-0.18.1/bin/gofix'
```

On older nixpkgs (6c64dabd3aa85e0c02ef1cdcb6e1213de64baee3), I get gotools 0.30.0, which does not yet contain gofix, so there is no collision.

Backporting the gopls update to 25.05 too should address the collision.

### Notify maintainers

@Mic92 @rski @SuperSandro2000 @zimbatm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417838
