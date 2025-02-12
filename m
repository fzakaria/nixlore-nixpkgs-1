From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nix, boehmgc}: fix build on OpenBSD
Date: Wed, 12 Feb 2025 22:32:40 +0000
Message-ID: <381569.c2654987443@nixpkgs.nixlore.dev>
In-Reply-To: <381569@nixpkgs.nixlore.dev>
References: <381569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381569#issuecomment-2654987443
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For nix, this was required for 2.24. For boehmgc... it's complicated. I imagine any program that wants to get access to this information and compiles for OpenBSD will have this problem, but I'd rather cross that bridge when we get there, since the number of patches that OpenBSD has on their llvm/lld/clang is absolutely mind-numbing, and I don't want to start importing them for fear we won't be able to stop. If it comes to it, we can try applying this particular linker script stdenv-wide, but I really think I would rather handle these cases one-off.
