From: "sciyoshi" <sciyoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-btrfs-fs: Use fakeroot and faketime
Date: Sun, 05 Nov 2023 17:59:16 +0000
Message-ID: <265686.c1793804467@nixpkgs.nixlore.dev>
In-Reply-To: <265686@nixpkgs.nixlore.dev>
References: <265686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265686#issuecomment-1793804467
X-GitHub-Login: sciyoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @iblech for the review!

> Just to confirm, the faketime addition is unrelated to the original issue you wanted to fix, yes?

Correct, I just copied what the ext4 code was doing. The issue encountered was that after booting, `nix-build --expr '{}'` would fail with a permission error on `/nix/var/nix/temproots` (specifically, this is the first check home-manager runs before activation and that was the primary thing failing) and there were errors in the log related to `/` and `/nix` being owned by a different user (non-root).

> If you have the time and energy to go the extra mile and a test (innixos/tests) to ensure we will not regress on this issue, that would be extra awesome.

I would be happy to but I'm not quite sure how one would go about writing a test for this. I don't see any tests even for the `make-ext4-fs.nix` module to base this off of.
