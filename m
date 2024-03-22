From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.11] expat: 2.5.0 -> 2.6.2
Date: Fri, 22 Mar 2024 10:44:38 +0000
Message-ID: <295859.c2014819145@nixpkgs.nixlore.dev>
In-Reply-To: <295859@nixpkgs.nixlore.dev>
References: <295859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295859#issuecomment-2014819145
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For CVE-2024-28757 it is indeed trivial to backport, see https://gist.github.com/LeSuisse/7e4372e2be8e76dbecdcc70fe07be34f
For CVE-2023-52426 we do not build with `-DEXPAT_DTD=OFF` so we should be fine.
The fix CVE-2023-52425 is not trivial at all to backport and bunch of things have changed since 2.5.0 (including the tests).

We could consider that patching CVE-2024-28757 is good enough for now but it looks like it is not unlikely we will be forced
to do the upgrade anyway before the end of life of 23.11 https://github.com/libexpat/libexpat/blob/R_2_6_2/expat/Changes#L14
