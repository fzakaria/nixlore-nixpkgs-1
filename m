From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: handle `*Phases` variables `__structuredAttrs`-agnostically
Date: Mon, 04 Nov 2024 01:35:43 +0000
Message-ID: <339117.c2453686223@nixpkgs.nixlore.dev>
In-Reply-To: <339117@nixpkgs.nixlore.dev>
References: <339117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339117#issuecomment-2453686223
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This might have caused #351010 `"${mingw-patch}/*.patch"` to break
> 
> This PR changed the semantics of the `__structuredAttrs = false` packages only when changing from `fooPhases+=(myPhase)` to `appendToVar fooPhases myPhase`.
> 
> The breakage of `patches = [ "${mingw-patch}/*patch" ]` seems like an issue of the globbing handling of `patches`, but the diff of this PR hasn't touched the code processing `patches`.
> 
> Does `patches = [ "${mingw-patch}/*patch" ]` work before the merging commit of this PR but break afterward?

Doing a bisect on the problematic branches, it appears that the breakage appeared [here](https://github.com/NixOS/nixpkgs/commit/bc0395ee6f9964065665adf3d365a2f93c3b4ca5) which doesn't seem to be part of this branch.
