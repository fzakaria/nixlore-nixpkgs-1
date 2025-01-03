From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.clang: remove -nostdlibinc flag
Date: Fri, 03 Jan 2025 17:57:12 +0000
Message-ID: <370180.c2569610754@nixpkgs.nixlore.dev>
In-Reply-To: <370180@nixpkgs.nixlore.dev>
References: <370180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370180#issuecomment-2569610754
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly, that's most of the issue. The other part is that ROCm wanted to pin GCC 12, but forgot to set `gccForLibs` in `wrapCCWith`, so it ended up using GCC 14 libstdc++ which has some incompatibilities (not exactly sure what changed).
