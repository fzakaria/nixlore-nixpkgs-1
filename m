From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Discourage use of extend
Date: Wed, 29 Jan 2025 11:11:06 +0000
Message-ID: <376033.rc1933687675@nixpkgs.nixlore.dev>
In-Reply-To: <376033.patch.55a11de1b047@nixpkgs.nixlore.dev>
References: <376033@nixpkgs.nixlore.dev> <376033.patch.55a11de1b047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376033#discussion_r1933687675
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -5,9 +5,36 @@
> [...]
> +    rattrs:
> +    let self = rattrs self // {
> +          /**
> +            Patch the Nixpkgs library
>  
> -  lib = makeExtensible (self: let
> +            The name `extends` is a bit misleading, as it doesn't actually extend the library, but rather patches it.
> +            It is merely a consequence of being implemented by `makeExtensible`.

The first sentence could be more purely descriptive what the function does without the note about "missleading" name.
```suggestion
            A function that applies patches onto the nixpkgs library. 
            Usage is discouraged for most scenarios.
            
            :::{.note}
            The name `extends` is a bit misleading, as it doesn't actually extend the library, but rather patches it.
            It is merely a consequence of being implemented by `makeExtensible`.
            :::
```
