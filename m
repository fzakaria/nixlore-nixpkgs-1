From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: disable PCRE2 JIT SEAlloc to avoid crashes
Date: Fri, 03 Jul 2026 17:33:12 +0000
Message-ID: <384302.c4878353562@nixpkgs.nixlore.dev>
In-Reply-To: <384302@nixpkgs.nixlore.dev>
References: <384302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384302#issuecomment-4878353562
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here’s a discussion from last year with lots of links: https://matrix.to/#/!ATURSDtpSAgOTfvtbq:lossy.network/$cWOE8kEXnmLPVyUyKVXFFRNU-zDLtI-NISeT69taxbg?via=nixos.org&via=matrix.org&via=tchncs.de.

Apparently PCRE2 should actually detect W^X and disable the JIT in that case, so we can just have one package and opt out of the protection for services where that’s a significant impact on performance. `--enable-jit-sealloc` is recommended against by upstream per the links in that conversation, and makes things buggy without actually reducing the attack surface posed by the JIT.
