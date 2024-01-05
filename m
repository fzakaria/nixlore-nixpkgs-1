From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keep the same behaviour for `copyToRoot` in `dockerTools.mkPureLayer` and `dockerTools.mkRootLayer`
Date: Fri, 05 Jan 2024 13:04:04 +0000
Message-ID: <278924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278924
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reading through the code in `dockerTools`, I noticed that the way `mkRootLayer` [treats `copyToRoot`](https://github.com/NixOS/nixpkgs/blob/5f70a5cbcaf73485bf364d3990cf615b7cfb67b2/pkgs/build-support/docker/default.nix#L440) is different from how `mkPureLayer` [treats `copyToRoot`](https://github.com/NixOS/nixpkgs/blob/5f70a5cbcaf73485bf364d3990cf615b7cfb67b2/pkgs/build-support/docker/default.nix#L368).

I haven't taken the time to understand the subtle difference of both treatments, but it looks like a potential issue that should be looked at. Ideally, both `mkRootLayer` and `mkPureLayer` should treat `copyToRoot` the same way. If this is an intended difference in treatment, that should at least be documented in the code for future folks that happen to read that code.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278924
