From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] release: forbid use of `lib.fileset` in Nixpkgs
Date: Tue, 31 Dec 2024 15:35:40 +0000
Message-ID: <369694.c2566541374@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694#issuecomment-2566541374
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it’s really nasty to run into, and it keeps happening; someone uses a normal‐looking API in a random package and then days later we find out that the installer test is trying to download a bunch of stuff for no obvious reason. The problem is that Nix is really bad at keeping track of which chroot store paths should be mapped transparently to `/nix/store/…` and which should have the full on‐disk path, and that leaks into the `builtins.filterSource` interface. Non‐`lib.fileset` users of the API tend to get lucky by not looking at the full path, so the inconsistent prefix doesn’t affect them. It may be possible to work around this in the filesets API but @infinisil wasn’t optimistic about being able to do that without making correctness worse when I asked, so I think this is the best way to stop the bleeding for now.

(FWIW, the tell‐tale sign – other than just “someone is using `lib.fileset`” – is that with a chroot store (actually it’s a little more elaborate, I think you need to be doing `-f '<nixpkgs>'` where that points either inside or outside of your chroot store, one of which confuses Nix) the computed `src` ends up incorrectly being an empty directory.)
