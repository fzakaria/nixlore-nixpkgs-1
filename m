From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmake is broken
Date: Thu, 19 Sep 2024 17:59:33 +0000
Message-ID: <342966.c2361841624@nixpkgs.nixlore.dev>
In-Reply-To: <342966@nixpkgs.nixlore.dev>
References: <342966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342966#issuecomment-2361841624
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. It's non-deterministic.

This is false. Try and rebuild today and you will see that it's the same date. This is due to the usage of `SOURCE_DATE_EPOCH` which is set to the youngest mtime of a file in the tarball which corresponds with the release date in most cases.

> 2\. It's totally unavailable on aarch64 macOS:

This is not an issue of the xmake package but the tbox one. Please create a packaging request for that package on Darwin.

> ```
> error: cannot open file: xmake.lua, Not access because it is busy
> ```

That smells like a packaging bug. Could you `strace -f -e file xmake ...` to figure out where it's trying to `openat()` that file?

The rest is likely caused by the unusccessful project init.

> My simple derivation works properly on macOS. May I create a PR for discussing?

Simple derivation of what exactly?

You are always free to create draft PRs.
