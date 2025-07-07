From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Mon, 07 Jul 2025 10:43:52 +0000
Message-ID: <390952.c3044430625@nixpkgs.nixlore.dev>
In-Reply-To: <390952@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#issuecomment-3044430625
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
>                  valueMeta.attrs = mapAttrs (n: v: v.checkedAndMerged.valueMeta) evals;
> +                valueMeta.evals = evals;
> ```

This looks redundant or wrong.
What's the purpose of this?

> ```diff
> +      freeformDefs = map (def: {
> ```

Floating this stuff out causes a space leak.
Although we have those all over the place, it's worth checking the impact on the final heap size.
Considering that this particular binding is only referenced by `config` (indirectly, but very much so), it'd be better to inline it, so that it can be released when `freeformMerged` has consumed it. (Best if `.isDefined` works, as commented)
Otherwise it will still be referenced through the scope that contains it, which is in turn likely referenced by any of the many thunks produced by `evalModules`.
- https://github.com/NixOS/nix/issues/8285
