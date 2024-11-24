From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evaluated: introduce nixpkgs package list evaluation as a package
Date: Sun, 24 Nov 2024 15:51:33 +0000
Message-ID: <357934.rc1855480305@nixpkgs.nixlore.dev>
In-Reply-To: <357934.rc1855450396@nixpkgs.nixlore.dev>
References: <357934@nixpkgs.nixlore.dev> <357934.rc1855450396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357934#discussion_r1855480305
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evaluated/evaluator.nix b/pkgs/by-name/ev/evaluated/evaluator.nix
> @@ -0,0 +1,40 @@
> [...]
> +          evaluated = builtins.tryEval tree;
> +        in
> +        if isFunction tree then
> +          builtins.trace ":tree: function ${pathStr} :tree:" null
> +        else if !evaluated.success then
> +          builtins.trace ":tree: exception ${pathStr} :tree:" null
> +        else if isDerivation tree then
> +          builtins.trace (builtins.unsafeDiscardStringContext ":tree: derivation ${pathStr} ${tree.drvPath} :tree:") null

> What would we do with the function diff? We cannot test those directly, can we? Should be added function not also obvious from reading the diff?

Can't test, yet, but it shows in the diff when another function is introduced. Maybe when we introduce some kind of `passthru.tests` for functions we could automate testing only the functions that changed and it's dependents.

BTW my intention here is to experiment with a different approach, like how faster or slower can we go if we builtins.trace the stuff instead of returning a data structure using nix-env, and running it on a derivation so it could be offloaded to a remote builder.

Maybe the implementation could be faster but I don't know how to optimize further.
