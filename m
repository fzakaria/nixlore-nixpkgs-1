From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 12 Aug 2024 10:23:04 +0000
Message-ID: <329721.c2283597611@nixpkgs.nixlore.dev>
In-Reply-To: <329721@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#issuecomment-2283597611
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using patches instead of a separate repository helped me to focus on fixing bugs while keeping the changes minimal. Ideally, some of these patches should be submitted to Apple, but I couldn’t find the intended communication channel (if there is any). Perhaps an email to `opensource@apple.com`?

Good luck with that 🫠 I don’t think Apple is really interested in outside contributions, unfortunately.

> Also Debian seems to be OK with using patches from Gentoo (see https://salsa.debian.org/debian/xar/-/tree/dda6fee008961942a2578e24aaa3b1ef7de795d1/debian/patches), so I don’t think it’d be an issue for other distributions to use patches from Nixpkgs.

Yes, I don’t think it’d be an issue per se, it’d just be unfortunate for other distributions to have to copy around so many patches and keep them in sync (more likely they’d bitrot, I reckon).

> Exactly, and because of history rewrites there is not much of a difference between a patch set and a Git repository that uses branch per upstream tag (like [cctools-port](https://github.com/tpoechtrager/cctools-port) does).

IMO the difference is that Git is better tooling to work with a bunch of stacked patches on top of an existing Git repository. The next person to work on updating these patches will probably start by recreating the exact Git repository that would otherwise be published with `git am`, like you said. If you’re more comfortable with the patch files, though, I’m okay with them. You are basically maintaining the upstream project now, though, for better or worse :)

> That said, if we decide to fork the repository, it should be done under the [NixOS](https://github.com/NixOS) organization. After all, Apple itself forked the original `xar` project because it was a hassle to maintain patches. Excerpt from [Apple’s xar](https://github.com/apple-oss-distributions/xar) README:

Most of the software we package comes from non‐NixOS repositories, but yeah, the downside is that we’d have to switch to another fork if the person taking care of the patches changes. GitHub does at least make that easy, though.
