From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] release: forbid use of `lib.fileset` in Nixpkgs
Date: Tue, 31 Dec 2024 16:14:44 +0000
Message-ID: <369694.c2566566522@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694#issuecomment-2566566522
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way this PR is done, it’ll only affect GHA / ofborg / Hydra, not external importers of Nixpkgs, since we stub out `lib.fileset` in the files that handle the release jobsets. In other words, downstream importers of Nixpkgs will get `lib.fileset` as normal, but our various CI builders will complain if they’re used in ways that could break anything we build. That’s also why some in‐tree stuff that we don’t build, like `passthru` tests of various derivations, continues to use `lib.fileset` – if any of that ever gets pulled into a release jobset `outPath` it’ll start complaining. (Of course it’ll continue to be subject to the Nix bug wherever you use it, but probably most people aren’t using chroot stores.)

This PR is definitely one I’d like to wait for the ofborg eval results on, just in case :) (and to see the perf stats, although it should only be one `lib.extend` call per Nixpkgs evaluation.)
