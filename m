From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.llvm: use libcxx under llvm platform
Date: Fri, 05 Jul 2024 09:51:30 +0000
Message-ID: <324489.c2210568866@nixpkgs.nixlore.dev>
In-Reply-To: <324489@nixpkgs.nixlore.dev>
References: <324489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324489#issuecomment-2210568866
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a problem with this, but what is the mechanism of the fix? My read is that this causes cmake to pass -stdlib=libc++, but this should already be the case within the toolchain being used to build LLVM if either of the given conditions are true. So I'm struggling to see how this would affect downstream things.

I looked for uses of `LLVM_LIBCXX_USED` but only found that it influences tests.
