From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.11] rspamd: 3.10.2 -> 3.11.1
Date: Wed, 23 Apr 2025 21:12:15 +0000
Message-ID: <395187.c2825513634@nixpkgs.nixlore.dev>
In-Reply-To: <395187@nixpkgs.nixlore.dev>
References: <395187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395187#issuecomment-2825513634
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can disable `-msse4.2` in vectorscan using cmake flags. But looking at Debian, they apparently aren't doing this either: https://sources.debian.org/src/vectorscan/5.4.11-2/debian/rules/#L6

But Debian's rspamd seems to depend on hyperscan by default which only requires SSE3: https://packages.debian.org/sid/rspamd

I'll prepare a PR that fixes compatibility with all `x86_64` processors.
