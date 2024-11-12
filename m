From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: workerd
Date: Tue, 12 Nov 2024 15:48:40 +0000
Message-ID: <355460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355460
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Workerd](https://github.com/cloudflare/workerd) is a JavaScript / Wasm server runtime based on the same code that powers [Cloudflare Workers](https://workers.dev/).

`workerd` interacts with [wrangler](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/wr/wrangler/package.nix) but at present isn't compiled from source or available separately. This has caused a number of issues [1](https://github.com/NixOS/nixpkgs/issues/235329) [2](https://github.com/NixOS/nixpkgs/issues/265653) [3](https://github.com/NixOS/nixpkgs/issues/322571).

Providing `workerd` as its own package has been [mused upon](https://github.com/NixOS/nixpkgs/issues/352287#issuecomment-2453513249). An [existing request](https://github.com/NixOS/nixpkgs/issues/176235) for [miniflare](https://github.com/cloudflare/miniflare) could likely be closed as `workerd` supersedes `miniflare`.

`workerd` is built with bazel, typically a [bleeding-edge version](https://github.com/cloudflare/workerd/blob/main/.bazelversion) beyond what [is in](https://github.com/NixOS/nixpkgs/blob/76612b17c0ce71689921ca12d9ffdc9c23ce40b2/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix#L46) `nixpkgs`.

It requires Node, Python, CC and tcl to build, and left to its own devices `bazel` attempts to download the compilers/runtimes necessary for this, which naturally are not NixOS compatible. The `envoy` package faces similar difficulties and resorts to [patching out the problematic code](https://github.com/NixOS/nixpkgs/blob/e6fa8c6399e996409853ae5e38b5fce1c44a06cd/pkgs/by-name/en/envoy/package.nix#L83).

CC wrangler maintainers: @dezren39 @seanrmurphy @ryand56 

**Metadata**

* homepage URL: https://github.com/cloudflare/workerd
* license: Apache 2
* platforms: POSIX
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355460
