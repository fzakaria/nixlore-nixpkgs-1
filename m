From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Wed, 10 Jul 2024 05:46:29 +0000
Message-ID: <325562.c2219612077@nixpkgs.nixlore.dev>
In-Reply-To: <325562@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#issuecomment-2219612077
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly I'm misguided by my own misconceptions of nixpkgs or general preconceptions or even both 😅 

First and foremost as written words can easily misread in their tone:
The mindset in which the following was written was friendly, appreciative, cooperative, and constructive. If it is perceived it otherwise for whatever reasons I kindly ask you, esteemed reader, to re-read this comment in the intended spirit and would appreciate feedback where the wording was misunderstood or ill-chosen 🙂 

I think separating packages by platform or installation method, i.e. from source or pre-built binary is heading into the right direction, yet there are several things that don't feel right to me about this as it is currently.

1. I find that a `-bin` or `-src` suffix makes discovering the package harder than it needs to be.
1. The `-bin` or `-src` suffix in this PR seem to be bound to the platform that the package is being installed on. What if in the future nixpkgs would like to offer a upstream-built binary for linux of pcsx2? Where would that reside in the nixpkgs (repo) tree?
1. As a user of a platform—in this case darwin—it does not matter to me whether the package is going to be installed from source or a pre-built binary and I would find it confusing if the package were named differently, in this case `pcsx2-bin` especially if the reason for this is a technical issue, possibly even a limitation of the current state of nixpkgs.
1. As a maintainer or contributor I'd prefer all related Nix code to reside under a single directory (or as much as possible)

I'm very much in favor of the `pkgs/by-name` direction that nixpkgs is heading in (especially with [NixOS/rfc#146](https://github.com/NixOS/rfcs/pull/146) and #325357 being actively worked on 👏) yet I do see value in a os-specific tree. Would it be possible and improve this PR by `git mv pkgs/by-name/pc/pcsx2-bin/package.nix pkgs/by-name/pc/pcsx2/darwin.nix` and adding `pcsx2 = ../pkgs/by-name/pc/pcsx2/darwin.nix { };` to `pkgs/top-level/darwin-packages.nix`?

Another approach could be to `pcsx2 = pkgs.pcsx2-bin;` in pkgs/top-level/darwin-aliases.nix and somehow inform darwin users who are trying to install `pcsx2` that the package is available on their platforms as `darwin.pcsx2` and/or `pcsx2-bin`.

I don't think I properly understand what you mean by "green-alias", @AndersonTorres, could you provide more context and an example, please?
