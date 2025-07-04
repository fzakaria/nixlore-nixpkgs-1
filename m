From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Fri, 04 Jul 2025 11:05:11 +0000
Message-ID: <418819.c3035632475@nixpkgs.nixlore.dev>
In-Reply-To: <418819@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#issuecomment-3035632475
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that compilers support the `-f{macro,debug}-prefix-map=…` argument that would let us do this without affecting diagnostics. However, it would require propagating compiler flags from these packages, which would be kind of awkward for CMake builds. I can pursue that if it’s desired but otherwise it might be best to land this simpler version to help reduce the ISO closure and so on quickly and leave fancier things that avoid patching the headers for future work. If people complain about the useless paths in error messages it’s probably a good idea.
