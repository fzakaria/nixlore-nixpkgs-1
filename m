From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Wed, 06 Aug 2025 16:35:41 +0000
Message-ID: <383165.c3160843134@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3160843134
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.nixos.org/t/blog-post-compiler-bootstrapping-in-nixpkgs/66791 Hopefully this helps --- I have recently tried to write up exactly what the bigger picture is! :)

Our LLVM packaging, GCC NG, and GHC NG all have these fundamental things in common:

- Build runtime libs in their own derivations, build compiler by itself
- If the compiler is multi-target, build the compiler only *once*, and reuse for each target
