From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 07:37:32 +0000
Message-ID: <265935.c1801244161@nixpkgs.nixlore.dev>
In-Reply-To: <265935@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#issuecomment-1801244161
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I still don't understand why that was deleted if this emergency PR is just trying to fix Darwin.
> 
> It wasn’t deleted. It was moved. If I added the condition for clang 16 after the existing one, `NIX_CFLAGS_COMPILE` wouldn’t have `-Wno-unused-command-line-argument` when building gfortran7 on a clang 16 platform like Darwin.

You moved it into a `if` block triggered only by `!atLeast11 && stdenv.cc.isClang`.  So for any build which is `is7` but doesn't trigger those conditions, the derivation will now contain `NIX_CFLAGS_COMPILE=null` whereas before it contained `NIX_CFLAGS_COMPILE=""`.  That's why you're getting non-Darwin rebuilds.

I appreciate the desire to do some refactoring while you're at it, but for an urgent emergency-fix PR like this it's better to prioritize keeping the changes focused and limited to only touching or adding `if (stdenv.isDarwin) { ... }` blocks.

This is likely our last merge of `staging-next` before the release, so if we screw up here there is no second chance.
