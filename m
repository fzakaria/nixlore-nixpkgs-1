From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron: Bump default version to v30
Date: Mon, 06 May 2024 16:58:41 +0000
Message-ID: <309248.c2096501300@nixpkgs.nixlore.dev>
In-Reply-To: <309248@nixpkgs.nixlore.dev>
References: <309248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309248#issuecomment-2096501300
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Blocking because of [#309041 (comment)](https://github.com/NixOS/nixpkgs/pull/309041#issuecomment-2094844146)
> 
> This PR was merged , that's the reason why I requested the rebase. Am I misunderstanding something?

This PR here (#309248) was opened *after* #309041 had been merged.

And the reason I have a blocking review here, is because we need to fix https://github.com/NixOS/nixpkgs/pull/309041#issuecomment-2094844146 (something I commented after #309041 had already been merged).

The easiest would be reverting 6a7a561360b5593e70a8f8ab72393b13fb83dc8a for now, until a newer version of `electron_30` is released.
There is a whole history to it (unfortunately):
- fb10ea41b2a080cb4ecac34aa12cf056d8d3f90e
- 85dfe83a86658f3fba80c050a774195f08fb378d
- #306010

As of now, there is no consumer of `electron_30` in nixpkgs (except #308970 I suppose).
This would obviously drastically change with this PR here, which, well, changes the default to `electron_30`.
