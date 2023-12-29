From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Fri, 29 Dec 2023 03:30:59 +0000
Message-ID: <270727.c1871702545@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1871702545
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was it considered to just rewrite the perl script in a compiled language and why was that discarded?

It was considered and discarded because such a bespoke solution would put a lot of maintenance burden on the NixOS community without much or any benefit. Where possible, I prefer solving problems with existing solutions instead of falling prey to "not invented here syndrome". 

> Also relying on an one of toy program in The critical chain with lots and lots of very specific define conditions does not feel great.

Yes I agree that we do not want this for eventual production usage, but (1) the whole option is currently experimental and (2) util-linux will eventually receive this functionality (see https://github.com/util-linux/util-linux/issues/2604) and (3) I view this less as a toy binary and more like the reference implementation since it's from the developer that implemented the kernel feature.
