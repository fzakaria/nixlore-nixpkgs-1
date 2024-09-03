From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars.withoutCheck: init
Date: Tue, 03 Sep 2024 18:27:01 +0000
Message-ID: <339303.rc1742495237@nixpkgs.nixlore.dev>
In-Reply-To: <339303.rc1742456992@nixpkgs.nixlore.dev>
References: <339303@nixpkgs.nixlore.dev> <339303.rc1742456992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339303#discussion_r1742495237
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1329,7 +1329,9 @@ with pkgs;
>  
>    replaceDependency = callPackage ../build-support/replace-dependency.nix { };
>  
> -  replaceVars = callPackage ../build-support/replace-vars { };
> +  replaceVars = callPackage ../build-support/replace-vars { } // {
> +    withoutCheck = callPackage ../build-support/replace-vars { doCheck = false; };
> +  };

I'll note that `callPackage` is used in cases like this where it doesn't actually resolve to a package, but rather to a factory function that will then produce packages/derivations. If there were something like a `callPackageFactory` function that included the ability to passthru additional contents, this would look quite a bit more sane.

The core piece of code that's creating this functor attrset is 

https://github.com/NixOS/nixpkgs/blob/4e2566ea2bf25af8b94d733bd610361226b09053/lib/customisation.nix#L264

As it is, I'm pretty sure that this specific feature doesn't yet justify `replaceVarsWith`, but if you feel quite strongly, I could introduce it.
