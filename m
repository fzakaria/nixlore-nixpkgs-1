From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: split includes to separate output
Date: Thu, 04 Jul 2024 07:11:31 +0000
Message-ID: <324400.c2208272526@nixpkgs.nixlore.dev>
In-Reply-To: <324400@nixpkgs.nixlore.dev>
References: <324400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324400#issuecomment-2208272526
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify what's going on:

- Programs built by LDC have references to LDC, even without `-g` or `-shared`.
- Without `-g` or `-shared`, these references are all to source files in Phobos. I think they're coming from `__FILE__` instances in exception constructor default arguments.
- LDC itself (the compiler binaries) is big, but it is also pulling in LLVM, which is even bigger.
- By moving the Phobos sources to a separate output (`include`), we can make it so that LDC-built programs only depend on those sources. Those sources in turn don't depend on anything, so we can avoid pulling in LLVM etc.
- Nothing changes from LDC's perspective, other than that the Phobos sources are at a new location. The output containing the compiler binaries now also references the output containing the includes.
- There is room for more improvements to do the same thing for `-shared` builds, if we can move the shared libraries to their own separate output as well. However, that one doesn't seem to be quite as simple as for `include`.
