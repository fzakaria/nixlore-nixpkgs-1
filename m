From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "e2fsprogs: build fuse2fs on darwin"
Date: Wed, 04 Sep 2024 15:57:22 +0000
Message-ID: <339412.c2329445836@nixpkgs.nixlore.dev>
In-Reply-To: <339412@nixpkgs.nixlore.dev>
References: <339412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339412#issuecomment-2329445836
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the relevant part of macFUSE is LGPL, as noted in our package definition for the stubs; [here’s the repository](https://github.com/macfuse/library). If it was non‐free the PR would have been a bigger issue as it would have made `e2fsprogs` non‐free by default :)

`xar` overriding `e2fsprogs` to disable FUSE like that seems reasonable, since it presumably only uses the library. @reckenrode pointed out that macFUSE could also just use a `xar` without ext2 support to unpack the `.pkg` and that would also break the loop enough to bring your PR back in. I’m not sure if we’d want to pull the macFUSE stubs into the stdenv bootstrap, though. If we do, we should probably build it from source, at least.

Sorry about the quick revert, but we needed to fix eval on `staging-next` rather than getting blocked on this. I’m happy to help get your PR back in if we can agree on what the best way to handle this is.
