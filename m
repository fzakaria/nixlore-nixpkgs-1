From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: init lib.stringsWithDeps.textClosureList
Date: Mon, 06 Jan 2025 09:41:39 +0000
Message-ID: <369776.rc1903926574@nixpkgs.nixlore.dev>
In-Reply-To: <369776.rc1901190883@nixpkgs.nixlore.dev>
References: <369776@nixpkgs.nixlore.dev> <369776.rc1901190883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369776#discussion_r1903926574
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -52,10 +52,101 @@ let
> [...]
> +    :::
> +
> +    Common real world usages are:
> +    - Ordering the dependent phases of `system.activationScripts`
> +    - Ordering the dependent phases of `system.userActivationScripts`
> +
> +    :::{.example}
> +    ## `lib.stringsWithDeps.textClosureList` real world example

This function is used by `textClosureMap` which is the next level abstraction. It is used to concatenate the dep strings into a multiline string (i.e. some `bash script`).

This is used to transform the nixos options for `system.activationScripts` which are a quite fundamental building block.

Examples: 

https://github.com/NixOS/nixpkgs/blob/1dd1c84bfe9a15f3fcf4e5561cfdc075931c4842/nixos/modules/config/users-groups.nix#L799


https://search.nixos.org/options?channel=24.11&show=system.activationScripts&from=0&size=50&sort=relevance&type=packages&query=activationScripts


It seems people also don't consistently use the helpers `fullDepEntry` `noDepEntry` `packEntry`)
