From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: Add patch to fix missing `Lerc` in libtiff-4.pc
Date: Sat, 15 Jun 2024 23:18:41 +0000
Message-ID: <320105.c2170967625@nixpkgs.nixlore.dev>
In-Reply-To: <320105@nixpkgs.nixlore.dev>
References: <320105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320105#issuecomment-2170967625
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The patch hasn't been accepted upstream yet. It might be prudent to wait for that to happen before adding it.

Maybe for a while, yes.

It's quite certainly correct to do this, as `libtiff`'s other build system (CMake instead of autoconf) does this as well.

I believe the only reason it isn't in their autoconf build system is that either they forgot it, or because in contrast to CMake, autoconf cannot check for the version number in which `Lerc` has a `.pc` file.

> * Which situation does this fix in nixpkgs? Is Lerc in nixpkgs' libtiff already not working?

This fixes `pkgsStatic.libwebp`.

In normal `pkgs`, it's already working; only fixes static builds.

> * Does this remove the need for `lerc` in `buildInputs`? Is it equivalent? Complementary? Or just not related to that line?

Unrelated to that line; `lerc` is still a dependency of `libtiff`.

> * We'll probably want a "TODO" comment marking this for `git revert` once the [upstream patch](https://gitlab.com/libtiff/libtiff/-/merge_requests/633) is in the latest release of libtiff.

Done.
