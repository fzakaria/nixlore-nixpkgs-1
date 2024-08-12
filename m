From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 12 Aug 2024 08:14:44 +0000
Message-ID: <329721.c2283354777@nixpkgs.nixlore.dev>
In-Reply-To: <329721@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#issuecomment-2283354777
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Have you considered forking the upstream repository so that other distros can source these fixes more easily and we don’t have to maintain them as a set of raw .patch files?

Using patches instead of a separate repository helped me to focus on fixing bugs while keeping the changes minimal. Ideally, some of these patches should be submitted to Apple, but I couldn’t find the intended communication channel (if there is any). Perhaps an email to `opensource@apple.com`?

>There are two downsides to maintaining a fork:

In addition to that, `xar` is _technically_ deprecated, and the number of patches needed to build and run it with modern hardware and software unfortunately reflects that.

```console
$ xar --help
DEPRECATION WARNING:
	xar is no longer under active development by Apple.
	Clients of xar should pursue alternative archive formats.

Usage: …
```

Other distributions apply a similar set of patches, but, as far as I’m aware, none test `xar` on all/any platforms and I happened to use a fairly common `aarch64-linux` platform where `xar` was broken :shrug:

Also Debian seems to be OK with using patches from Gentoo (see https://salsa.debian.org/debian/xar/-/tree/dda6fee008961942a2578e24aaa3b1ef7de795d1/debian/patches), so I don’t think it’d be an issue for other distributions to use patches from Nixpkgs.

>It’s easier to rebase patches on top of a new dump, but you can’t do that in a repo due to rewriting history.

Exactly, and because of history rewrites there is not much of a difference between a patch set and a Git repository that uses branch per upstream tag (like [cctools-port](https://github.com/tpoechtrager/cctools-port) does).

That said, if we decide to fork the repository, it should be done under the [NixOS](https://github.com/NixOS) organization. After all, Apple itself forked the original `xar` project because it was a hassle to maintain patches.
Excerpt from [Apple’s xar](https://github.com/apple-oss-distributions/xar) README:
>Patched folder, included in the project contain some patches on the original project xar-1.4.tar.gz. This project was created because creating changes ontop of the original open source project has become a serious hassle.

The patches in this PR can be applied on top of the Apple’s Git repository with `git am`.
