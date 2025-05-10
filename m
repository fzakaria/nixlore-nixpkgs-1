From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snappy: revert "1.2.1 -> 1.2.2"
Date: Sat, 10 May 2025 15:09:34 +0000
Message-ID: <405879.c2868956570@nixpkgs.nixlore.dev>
In-Reply-To: <405879@nixpkgs.nixlore.dev>
References: <405879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405879#issuecomment-2868956570
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I see what's wrong.  I looked at diffs of the `./result-dev/`, and in `snappy-1.2.2-dev/lib/cmake/Snappy/SnappyTargets.cmake` they added an `INTERFACE_SOURCES` line that assumes everything is in a single prefix (and in nixpkgs it is not).  So those include files are then searched in `.out` instead of `.dev` and not found...

EDIT: that kind of thing might be worth fixing upstream.
