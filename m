From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: fix broken aarch64 build due to missing plugin test
Date: Sat, 30 Dec 2023 18:50:26 +0000
Message-ID: <277032.c1872583081@nixpkgs.nixlore.dev>
In-Reply-To: <277032@nixpkgs.nixlore.dev>
References: <277032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277032#issuecomment-1872583081
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I was unable to determine from reading the Nix expressions for `beets` so far is why without this change, only aarch64 builds seem to fail (my x86_64 box doesn't complain if I run `nix-build -A pkgs.beets` from current master). If anyone knows the reason for this, I'd be glad to learn why :)

Hmm, I think that the line:

https://github.com/NixOS/nixpkgs/blob/526a39a14012ec0ea3e3addd77e9d3364a084d5f/pkgs/tools/audio/beets/builtin-plugins.nix#L15

Together with:

https://github.com/NixOS/nixpkgs/blob/526a39a14012ec0ea3e3addd77e9d3364a084d5f/pkgs/tools/audio/essentia-extractor/default.nix#L37

Makes beets' `aarch64-linux` build disable the `absubmit` plugin, and hence try to disable the tests for it, via the following line:

https://github.com/NixOS/nixpkgs/blob/526a39a14012ec0ea3e3addd77e9d3364a084d5f/pkgs/tools/audio/beets/common.nix#L105

However, I'm a bit surprised that the architecture `i686-linux` isn't equal to `aarch64-linux`...

I too experienced issues with the `testPaths` when I enable and disable plugins in my personal overlay. I tried to raise a discussion about this in https://github.com/NixOS/nixpkgs/pull/268598#issuecomment-1837532382 - the PR where beets' plugins' Nix API, added support for disabling tests automatically for plugins that are disabled via the like that.

Another issue, is that `beets-unstable` had it's default `testPaths` changed. Meaning that now this line:

https://github.com/NixOS/nixpkgs/blob/526a39a14012ec0ea3e3addd77e9d3364a084d5f/pkgs/tools/audio/beets/common.nix#L39

Should use `test/plugins/test_${name}.py` for `beets-unstable`.
