From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 18 Mar 2025 13:32:27 +0000
Message-ID: <365057.r2694493913@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#pullrequestreview-2694493913
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for your work here Tristan. I'm looking to @emilazy to give the ✅ , but I think we are agreed:

1. Using well-known strings with symbolic meaning is the right direction, rather than `is*` and `use*` functions attached to the stdenv.
2. Splitting apart the concept of the "toolchain" into "cc", "bintools", "cxxlib", "unwinderlib", "rtlib", and "linker" allows derivations to tune their behavior wisely in the face of the combinatorial explosion of possibilities.
3. We should expect to continue to evolve this system over the course of the next few releases as the codebase adopts and reacts to these well-known strings -- and introduces more, because the innovation train isn't stopping soon.

I'd like to do a build on staging once the merge conflicts are resolved and at least one of @reckenrode or @emilazy accepts, then merge.

What say you all?

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
