From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: 2.47.2 -> 2.48.1
Date: Sat, 25 Jan 2025 22:31:01 +0000
Message-ID: <372784.c2614120166@nixpkgs.nixlore.dev>
In-Reply-To: <372784@nixpkgs.nixlore.dev>
References: <372784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372784#issuecomment-2614120166
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone has an idea why some tests from https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/tests.nix#L49 are now suddenly failing? Do we just update the hashes?

Ah! I've just looked at the different test outputs. The issue, at least for `tests.fetchgit.leave-git` is that the old version of Git created an empty `.git/branches` directory, which the new version omits. The culprit is https://github.com/git/git/commit/ed060aa0a35f5d0e201af45c6a32c405db4c2654.

I'm not sure the best way to handle this. Options I can see:

1. Update the hashes for the now-failing tests in `tests.fetchgit` only. That'll mean anything else that uses `leaveDotGit`, or anything that implies that, will be broken.
2. Work out everything in nixpkgs that uses `leaveDotGit` and fix that up, too. I'm not entirely sure how to achieve that, but it sounds like something that at least _ought_ be straightforward. This will still break anything external that uses that function.
3. Change `fetchgit` to add the `.git/branches` directory back. This avoids breaking anything, but I'm not a fan of undoing upstream changes like that.

I'd default to option 2 + a release note, but I'd be interested in thoughts from people who've been doing this longer than I have!
