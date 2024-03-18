From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.11] expat: 2.5.0 -> 2.6.2
Date: Mon, 18 Mar 2024 20:20:47 +0000
Message-ID: <295859.c2004897566@nixpkgs.nixlore.dev>
In-Reply-To: <295859@nixpkgs.nixlore.dev>
References: <295859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295859#issuecomment-2004897566
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So.. CVE-2024-28757's patch looks trivial.

CVE-2023-52426's patch looks slightly less trivial but I'd guess *probably* backportable

CVE-2023-52425's patch looks more significant.

Debian have left these three unfixed for now, so it's _possible_ a backport isn't feasible. Though in the meantime they've clearly weighed that the risk from these vulnerabilities (just DoS after all) doesn't outweigh the risks in bumping.

The issue is that "breaking changes" are not always obvious from the changelog. We've had single-patchversion bumps of expat cause breakage in the past.
