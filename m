From: "koverstreet" <koverstreet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernel/common-config: add MEM_ALLOC_PROFILING by default
Date: Tue, 28 May 2024 00:46:42 +0000
Message-ID: <315100.c2134179992@nixpkgs.nixlore.dev>
In-Reply-To: <315100@nixpkgs.nixlore.dev>
References: <315100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315100#issuecomment-2134179992
X-GitHub-Login: koverstreet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also worth noting - the overhead looks as high as it does because the slub fastpath is _really_ fast. It's a double word non locked cmpxchg - no disabling of interrupts, no atomic instructions, not even disabling of preemption. You basically never see it show up in profiles.
