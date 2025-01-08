From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gittyup: Fix build with GCC 14
Date: Wed, 08 Jan 2025 23:44:56 +0000
Message-ID: <372123.c2578890745@nixpkgs.nixlore.dev>
In-Reply-To: <372123@nixpkgs.nixlore.dev>
References: <372123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372123#issuecomment-2578890745
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer setting NIX_CFLAGS_COMPILE to `-Wno-error=calloc-transposed-args`

I have considered doing this, but instead have decided to simply patch the affected file. That's cleaner than silencing the error. I guess this is also easier to maintain; the patch will likely no longer apply when the next upstream release makes it into `nixpkgs`, and at that point it can be removed again.
