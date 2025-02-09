From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Sun, 09 Feb 2025 14:23:31 +0000
Message-ID: <370750.c2646326423@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2646326423
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Now there's lots of `pkg: fix noBrokenSymlinks` PRs all over nixpkgs, and they just nuke paths without any check whether the path being removed is problematic. I see that as a long-term issue.

Example:

Why is path `$out/foo` removed from this package? [looking in git history] Oh, at some point in the past it contained a broken symlink, but it now it (should) contain a valid file and we didn't notice because there was no build time check for it.

I'd suggest to

1. Revert the hook.
2. Extend the hook to add option(s) to delete the erronous paths, via some filter/glob/list/bool.
3. Re-enable the hook.
