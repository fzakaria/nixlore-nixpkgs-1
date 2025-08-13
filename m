From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Wed, 13 Aug 2025 10:25:50 +0000
Message-ID: <390952.c3183190724@nixpkgs.nixlore.dev>
In-Reply-To: <390952@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#issuecomment-3183190724
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```diff
> > +      freeformDefs = map (def: {
> > ```
> 
> Floating this stuff out causes a space leak. Although we have those all over the place, it's worth checking the impact on the final heap size. Considering that this particular binding is only referenced by `config` (indirectly, but very much so), it'd be better to inline it, so that it can be released when `freeformMerged` has consumed it. (Best if `.isDefined` works, as commented) Otherwise it will still be referenced through the scope that contains it, which is in turn likely referenced by any of the many thunks produced by `evalModules`.
> 
>     * [Naive thunk closures cause unnecessary space leaks nix#8285](https://github.com/NixOS/nix/issues/8285)

Thanks, thats good to know. i'll try move it back into the let binding again after we are done with #391544 

We've basically discovered, that it would be better to integrate with merge.v2 because that would give us the new merge  interface that natively allows exposing metadata
