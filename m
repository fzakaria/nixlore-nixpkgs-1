From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Thu, 09 Nov 2023 18:07:33 +0000
Message-ID: <266172.c1804313039@nixpkgs.nixlore.dev>
In-Reply-To: <266172@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#issuecomment-1804313039
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hydra log from the top of this issue has been deleted so I can't see the failure.

I suspect the root cause is that Darwin's `libcxx` doesn't have `isLLVM=true` even though it is LLVM-based:

https://github.com/NixOS/nixpkgs/blob/ab5d8762780613cc7f99132ba29f8e6ef950178e/pkgs/build-support/cc-wrapper/default.nix#L528-L533
