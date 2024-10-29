From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interactive tests leave files in `/tmp`, causing problems for other users
Date: Tue, 29 Oct 2024 23:08:45 +0000
Message-ID: <352146.c2445486244@nixpkgs.nixlore.dev>
In-Reply-To: <352146@nixpkgs.nixlore.dev>
References: <352146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352146#issuecomment-2445486244
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might be even worse than I thought. It seems that even a test that's terminated normally (`C-d`) leaves some files behind at `/tmp/vm-state-*`, causing the same test to fail when run by another user.

This particular issue is being tracked upstream at https://github.com/NixOS/nix/issues/5207. I will say that its really bad that `/tmp` is used at all directly by the builder, shouldn't it be sandboxed? I had always assumed the builder made a `$TMPDIR/nix-build-<drv>-<blahblah>`, which had `unshare` mounts setup within such as `/build`, `/tmp` and whatever else. If it isn't already, `/tmp` should be part of that.
