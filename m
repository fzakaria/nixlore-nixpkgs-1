From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evaluated: introduce nixpkgs package list evaluation as a package
Date: Sun, 24 Nov 2024 16:03:45 +0000
Message-ID: <357934.rc1855482778@nixpkgs.nixlore.dev>
In-Reply-To: <357934.rc1855450396@nixpkgs.nixlore.dev>
References: <357934@nixpkgs.nixlore.dev> <357934.rc1855450396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357934#discussion_r1855482778
X-GitHub-Login: Mic92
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

Sure. I just wanted to summarize of how things work today. I also did some experimenting in the past with walking the tree with nix, but wasn't able to beat the C++ function that nix-env uses internally back than. Also this new github eval goes in a similar direction.
