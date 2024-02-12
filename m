From: "bbalp" <bbalp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] glibc: 2.38-27 -> 2.38-44
Date: Mon, 12 Feb 2024 13:38:16 +0000
Message-ID: <285329.c1938697079@nixpkgs.nixlore.dev>
In-Reply-To: <285329@nixpkgs.nixlore.dev>
References: <285329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285329#issuecomment-1938697079
X-GitHub-Login: bbalp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after reading both the PR mitigation, and what Qualys described in the document listed above, here are my comments.

1. Thank you for the fix in #285587, I see that you folks limited argv[0] size to 512, even though Qualys was mentioning 1024. I don't know the reason, but sounds good to me.
2. The qsort memory corruption has no CVE associated to it. And as far as I can tell, is unrelated to the CVEs listed above. The fix in this PR here is adressing the qsort vulnerability, therefore has never adressed the CVEs above, and therefore the other PR is not mitigating the qsort memory corruption. The only mention to the above CVEs in the Qualys document regarding qsort was only related to patching management concerns I believe.

I would be glad to know if I am confusing anything, but I really couldn't find any reason to think the qsort memory corruption is addressed yet in 23.11.
