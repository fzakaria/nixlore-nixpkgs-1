From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildah` fails to build on `x86_64-darwin`
Date: Sun, 03 Nov 2024 14:18:22 +0000
Message-ID: <353393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353393
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

buildah doesn't build on `x86_64-darwin` since it fails to assemble `entrypoint_amd64.s`

https://hydra.nixos.org/build/276907303/log

Last working build was one of the `1.32.2` builds (but also starts breaking on this version)

https://hydra.nixos.org/build/244006791

From the log it looks like it didn't try to assemble entrypoint and used the committed copy.

There is a `1.32.2` build where it starts trying to assemble and failing like the current builds

https://hydra.nixos.org/build/244277503/nixlog/1

So it seems like it wasn't a change to the source but to the build environment. Maybe `as` wasn't in the `PATH` prior to this?

### Steps To Reproduce
Steps to reproduce the behavior:
1. look at the hydra output or build on `x86_64-darwin`

### Expected behavior
A clear and concise description of what you expected to happen.

I guess build. It's not super clear that upstream supports darwin beyond it being mentioned as a cross target in the Makefile, maybe better mentioned somewhere else.

### Additional context
Add any other context about the problem here.

I've not dug too deeply but I guess the target platform for `entrypoint_amd64.s` is maybe `x86_64-linux` so some flags might need adding to the Makefile upstream?
https://github.com/containers/buildah/blob/main/Makefile#L83

### Notify maintainers

@saschagrunert @vdemeester

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353393
