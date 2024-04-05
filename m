From: "iliana" <iliana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename confusable license attributes (`apsl20`, `lgpl2Only`, `lgpl2Plus`)
Date: Fri, 05 Apr 2024 19:07:16 +0000
Message-ID: <301908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301908
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There are a few easily-confusable license attrs in `lib/licenses.nix` that I would like to "rename" (create new names, and deprecate the old ones, fixing references tree-wide) to help prevent contributors from using incorrect license identifiers in the future. I'm filing an issue to get input before I go and embark on the work described below.

My main example is that `apsl10` and `apsl20` should be renamed (perhaps to `apple-apsl10` and `apple-apsl20`, or `applepsl10` and `applepsl20` given `amazonsl` as precedent). `apsl20` is commonly confused for being the Apache License 2.0, whose attr is actually `asl20`. This has been fixed a handful of times:
- https://github.com/NixOS/nixpkgs/pull/153217
- https://github.com/NixOS/nixpkgs/pull/240257
- https://github.com/NixOS/nixpkgs/pull/257429
- https://github.com/NixOS/nixpkgs/pull/270430

There are also some recent commits referencing `apsl20` that don't seem right either but I haven't fully investigated them.

I've also just recently found that `lgpl2{Only,Plus}` is sometimes used instead of the correct `lgpl21{Only,Plus}`. `lgpl2` refers to the [GNU _Library_ General Public License v2](https://spdx.org/licenses/LGPL-2.0-or-later.html) (1991), and `lgpl21` refers to the [GNU _Lesser_ General Public License v2.1](https://spdx.org/licenses/LGPL-2.1-or-later.html) (1999). I identified this because Nix itself has the wrong license listed in meta ([Nix is LGPLv2.1+](https://nixos.org/manual/nix/stable/#license)):

https://github.com/NixOS/nixpkgs/blob/971cfcf9376af1298dce418aef3d7cdc1ac97da8/pkgs/tools/package-management/nix/common.nix#L257-L267

On the master branch presently there are 237 references to `lgpl2Plus`, 46 references to `lgpl2Only`, and 134 references to `lgpl2`. It seems likely that most of these are incorrect but I would need to hand-audit all of them.

I'm not sure what I'd rename the `lgpl2` prefix to; possibly `lgpl20` is sufficient to get people to check for the right one.

I haven't read all of `lib/licenses.nix` yet to look for other confusable candidates.

### Notify maintainers
@alyssais (based on CODEOWNERS)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301908
