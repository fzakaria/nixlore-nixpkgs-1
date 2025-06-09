From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 09 Jun 2025 13:40:20 +0000
Message-ID: <413255.c2955829175@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2955829175
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just as a comment. I'm running on a apple silicon linux with 16k pages and I get an error when building this PR about a jemalloc pagesize mismatch:

You would have to set `doCheck=false` to skip the tests to finish the build, but FEX indeed doesn't support running on kernels with 16K page sizes. The common Asahi workaround is to run FEX in a microvm. https://github.com/nrabulinski/nixos-muvm-fex might help, but it's in experimental state AFAIK.
