From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cache cross toolchains on aarch64-darwin
Date: Sun, 28 Jan 2024 08:35:04 +0000
Message-ID: <284465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284465
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`aarch64-darwin` is ~~slowly~~ quickly becoming the main darwin architecture. I think it would make sense to start binary caching cross toolchains for it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build -f . pkgsCross.aarch64-multiplatform.<pkg>`
2. It takes hours to build the cross toolchain before building the actual package

### Expected behavior
The toolchain should be binary cached so it starts building `<pkg>` (or its dependencies) immediately.

### Additional context

We currently list `supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]` in `release-cross.nix`.

I presume we just need to add `aarch64-darwin` to it? I guess we also need to consider the additional build time this is going to add to Hydra?

One alternative is also to drop `x86_64-darwin` if additional build time is a major problem. Though that probably uses different hardware? I'm not actually familiar with nixpkgs infra.

### Notify maintainers

@reckenrode @wegank @Ericson2314 @sternenseemann @Artturin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284465
