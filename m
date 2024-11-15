From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang: move add-nostdlibinc-flag.patch to cc-wrapper
Date: Fri, 15 Nov 2024 12:55:16 +0000
Message-ID: <356162.c2478752449@nixpkgs.nixlore.dev>
In-Reply-To: <356162@nixpkgs.nixlore.dev>
References: <356162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356162#issuecomment-2478752449
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we’re not passing it to GCC, is GCC currently leaky in the same way Clang would be without this flag? If so, then I don’t think it’s worth it to bother passing it at all, given the pitfalls.

`strace -efile -f gcc -c test.c |& grep usr` gives empty output, so I figure it has the `-nostdlibinc`-ish behaviour needed in the current nixpkgs build.
