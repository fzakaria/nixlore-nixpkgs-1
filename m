From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Prisma
Date: Sun, 09 Feb 2025 09:54:30 +0000
Message-ID: <380427.c2646153887@nixpkgs.nixlore.dev>
In-Reply-To: <380427@nixpkgs.nixlore.dev>
References: <380427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380427#issuecomment-2646153887
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely root cause of issue is here: #370750 (stdenv: add no-broken-symlinks hook #370750)

The hook can be disabled by setting dontCheckForBrokenSymlinks , but that is an ugly workaround, not a real fix.

Correct solution is to fix the 115 dangling symlink issue(s) in the Prisma code.
