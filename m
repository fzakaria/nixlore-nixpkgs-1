From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dockerTools.buildImage` (and others) doesn't support `OnBuild` instructions
Date: Sat, 30 Dec 2023 02:57:24 +0000
Message-ID: <277644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277644
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The functions provided by `dockerTools` (such as `buildImage`, `buildLayeredImage`, and so on) support a `fromImage` attribute in their arguments. This allows one to pass a base image to be built upon (similar to the `FROM imagename` in a Dockerfile). However, if a base image has any [`OnBuild` triggers](https://docs.docker.com/engine/reference/builder/#onbuild), those won't be run when using the functions from `dockerTools`.

This is a somewhat niche use case and I'm not affected by it, but I thought it would be good to at least create this issue so other people can be aware if they ever encounter this, and perhaps to provide a good challenge for someone feeling courageous enough to fix this :smiley: 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277644
