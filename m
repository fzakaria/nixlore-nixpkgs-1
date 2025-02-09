From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimix-icon-theme
Date: Sun, 09 Feb 2025 09:54:03 +0000
Message-ID: <380439.c2646153749@nixpkgs.nixlore.dev>
In-Reply-To: <380439@nixpkgs.nixlore.dev>
References: <380439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380439#issuecomment-2646153749
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely root cause of issue is here: https://github.com/NixOS/nixpkgs/pull/370750 (stdenv: add no-broken-symlinks hook https://github.com/NixOS/nixpkgs/pull/370750)

The hook can be disabled by setting dontCheckForBrokenSymlinks , but that is an ugly workaround, not a real fix.

Correct solution is to fix the symlink issues in the vimix-icon-theme code.
