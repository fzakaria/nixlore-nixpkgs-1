From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renovate
Date: Sun, 09 Feb 2025 10:24:59 +0000
Message-ID: <380391.c2646164826@nixpkgs.nixlore.dev>
In-Reply-To: <380391@nixpkgs.nixlore.dev>
References: <380391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380391#issuecomment-2646164826
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely root cause of issue is here: #370750 (stdenv: add no-broken-symlinks hook #370750)

The hook can be disabled by setting dontCheckForBrokenSymlinks , but that is an ugly workaround, not a real fix.

Correct solution is to fix the 402 dangling symlink issue(s) in the renovate code.
