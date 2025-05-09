From: "dpomykala" <dpomykala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_vimPlugins.avante-nvim_0.0.23_=E2=86=92_latest_?= =?utf-8?q?revision?=
Date: Fri, 09 May 2025 13:59:45 +0000
Message-ID: <405588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405588
X-GitHub-Login: dpomykala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

vimPlugins.avante-nvim

### Upstream version

The latest revision from the main branch

### Nixpkgs version

v0.0.23

### Changelog

_No response_

### Additional context

The GH releases and version tags in the avante.nvim repo refer to the Rust libs used by the plugin, **not to the plugin itself**. As far as I know, there is no versioning for the plugin at this stage of the project. The maintainer recommends installing the latest revision from the main branch and even explicitly says to **absolutely not use 0.0.23** (the latest version tag/release).

I found out about it [here](https://github.com/yetone/avante.nvim/issues/1815#issuecomment-2863932505), but it's also somewhat indicated in the installation [example](https://github.com/yetone/avante.nvim/blob/8f96d4319df662c8069ce82307d03bb1da2d0554/README.md?plain=1#L77) for lazy.nvim:

```
{
  "yetone/avante.nvim",
  event = "VeryLazy",
  version = false, -- Never set this value to "*"! Never!
...
}
```

Note the `version = false` and the comment next to it. I don't use lazy.nvim, but from what I understand, `version = false` means "use the latest commit on the default branch". On the other hand, `version = "*"` means "use the latest stable (non-pre-release) tag" - currently v0.0.23.

---

Currently, the `vimPlugins.avante-nvim` package in nixpkgs [pins down](https://github.com/NixOS/nixpkgs/blob/0719ce000259f3693377b0d6fb2df0b01e2a6ecf/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix#L15) the version to v0.0.23, which is not recommended as described above. The 0.0.23 release is from **2 months ago** (9 Mar, 2025), so it's quite **outdated**.  This can be a problem, especially for a project that changes so rapidly. Also, the project documentation refers to the current HEAD and might not always match the old version in nixpkgs.

The solution would be to use the latest revision from the main branch. Based on the [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning), we could use one of the following versioning schemes:
1. `0.0.23-unstable-2025-05-09` - where `0.0.23` is the latest version tag/release.
2. `0-unstable-2025-05-09`

I think the second one is better, as versions/releases do not correlate to the plugin directly (but rather to Rust libraries).

We still need to build these Rust libs, so I see two options:
1. We use the same latest revision from the main branch both for the plugin and Rust libs.
2. We use the latest revision for the plugin, but the latest version tag (currently v0.0.23) for Rust libs. 

Also, I am not sure do these changes affect `updateScript` in any way?

I am happy to provide a PR for this, but I would like to get some feedback from maintainers first.

### Notify maintainers

@ttrei @aarnphm @omarcresp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405588
