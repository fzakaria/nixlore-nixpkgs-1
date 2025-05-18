From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: add darwin support
Date: Sun, 18 May 2025 20:31:14 +0000
Message-ID: <406307.rc2094619479@nixpkgs.nixlore.dev>
In-Reply-To: <406307.patch.8d49a2fb2196@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev> <406307.patch.8d49a2fb2196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307#discussion_r2094619479
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -163,6 +209,8 @@ let
>            done
>          ) &
>  
> +        trap "kill %%" EXIT

This isn't going to work if anyone adds another background job later on, since the jobspec here is evaluated at EXIT time instead of right now.

```suggestion
        trap "kill $(jobs -p %%)" EXIT
```

Also I just want to point out that stdenv installs a default exit handler that this overwrites. That may not matter at all, if nothing installs a `failureHook` or `exitHook`, but if you want to preserve that you could switch this over to adding both a `failureHook` and `exitHook` (or just a `failureHook` and adding an explicit kill after the `xargs` finishes).
