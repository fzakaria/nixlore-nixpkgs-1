From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Fri, 03 May 2024 17:11:09 +0000
Message-ID: <307184.c2093434777@nixpkgs.nixlore.dev>
In-Reply-To: <307184@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#issuecomment-2093434777
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also ambiguous to me is whether the suggestions address your comment that the symbols are duplicated. I had a quick look for duplicated symbols with nm building `pkgsStatic.pkgsLLVM.llvmPackages_17.libcxx`, but I don't see them. If the problem is still present please would you mind sharing what test I can use as to whether it's right?

it is fixed with the suggested changes. i listed a test in https://github.com/NixOS/nixpkgs/pull/307184#issuecomment-2084096802 `nix-build -A libcxx  && ar t result/lib/libc++.a`. `ar t result/lib/libc++.a` lists the objects in the archive. before this change the objects from `libc++abi.a` were added twice for llvm16+, with the change only once. `nm` also shows the duplicates. before this change there were 8024 lines listed for llvm17 libc++.a, after this change there are 6364.
