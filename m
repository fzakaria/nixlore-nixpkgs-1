From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 04 Apr 2024 20:22:22 +0000
Message-ID: <293838.c2038139892@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2038139892
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-n-n-a-l-e-e
> 
> > so we are not trying to guarantee that src evaluates correctly. the new implementation doesn't require src to evaluate meta attributes.
> 
> The new implementation being #300313? Which contains this code?
> 
> ```
>       # NOTE: this will fail if src fails to eval, in that case either set meta.repository manually to prevent this default from being evaluated, or just make sure src doesn't fail to eval.
>       repository =
>         if attrs ? src.meta.homepage
>         then attrs.src.meta.homepage
>         else if attrs ? srcs && isList attrs.srcs
>         then unlist (map (src: src.meta.homepage) (filter (src: src ? meta.homepage) attrs.srcs))
>         else [];
> ```
> 
> That's the code that doesn't require `src`? The code that fails ‘if src fails to eval’? Can you clarify?

right. `src` not evaluating will not prevent access to other fields in meta, which was the issue before. trying to evaluate `repository` will still be problematic but i'm not sure it's worth adding additional checks to repository to prevent errors related to src. it's possible, checking that sourceProvence isSource, but perhaps not necessary. my point is that adding the repository field will not break current usage.
