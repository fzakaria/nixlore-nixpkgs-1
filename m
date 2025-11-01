From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Sat, 01 Nov 2025 19:11:23 +0000
Message-ID: <416089.c3476687329@nixpkgs.nixlore.dev>
In-Reply-To: <416089@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#issuecomment-3476687329
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Wolfgang!

I have some work on this locally, but I won't have time to work on this more till December. 

The main tricky thing is dealing with https://github.com/NixOS/nixpkgs/pull/416089#discussion_r2421392088

We either have to:
- inject lld into dev shells and Haskell derivations (hacky, approach adopted in this PR) 
- switch to a stdenv with lld for Haskell packages
- patch GHC so that it calls the C compiler such that the linker from the settings file is actually available to it even if it's not on the PATH (hacky, cause then you won't have lld on your path in dev shells)
