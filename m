From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 04 Apr 2024 20:05:58 +0000
Message-ID: <293838.c2038113162@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2038113162
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-n-n-a-l-e-e

> so we are not trying to guarantee that src evaluates correctly. the new implementation doesn't require src to evaluate meta attributes.

The new implementation being #300313? Which contains this code?

```
      # NOTE: this will fail if src fails to eval, in that case either set meta.repository manually to prevent this default from being evaluated, or just make sure src doesn't fail to eval.
      repository =
        if attrs ? src.meta.homepage
        then attrs.src.meta.homepage
        else if attrs ? srcs && isList attrs.srcs
        then unlist (map (src: src.meta.homepage) (filter (src: src ? meta.homepage) attrs.srcs))
        else [];
```

That's the code that doesn't require `src`? The code that fails ‘if src fails to eval’? Can you clarify?

@lolbinarycat

> anyways, by that argument, some combination of config options could cause nixpkgs as a whole to stop evaluating, since we're not testing every permutation.

Yes, some combination of config options could do that. I don't know what point you're trying to make with that statement.
