From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] glibc: 2.38-27 -> 2.38-44
Date: Mon, 12 Feb 2024 15:09:22 +0000
Message-ID: <285329.c1938859378@nixpkgs.nixlore.dev>
In-Reply-To: <285329@nixpkgs.nixlore.dev>
References: <285329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285329#issuecomment-1938859378
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbalp This PR addresses more than just the qsort vuln (note the change to the master patch).

I think I recall someone in the security channel mentioning that it seems unlikely that anyone is using a non-transitive comparison function with qsort, which seems sensible to me. Note this from the glibc team:

> This memory corruption in the GNU C Library through the qsort function is invoked by an application passing a non-transitive comparison function, which is undefined according to POSIX and ISO C standards. As a result, we are of the opinion that the resulting CVE, if any, should be assigned to any such calling applications and subsequently fixed by passing a valid comparison function to qsort and not to glibc. We however acknowledge that this is a quality of implementation issue and we fixed this in a recent refactor of qsort. We would like to thank Qualys for sharing their findings and helping us validate our recent changes to qsort.


In any case, you can use the PR I linked above if you want the fix sooner, and once that PR gets merged it will be available more broadly.
