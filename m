From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 10:49:01 +0000
Message-ID: <403839.rc2134620771@nixpkgs.nixlore.dev>
In-Reply-To: <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134620771
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -483,44 +511,44 @@ let
> [...]
> +
>      in
>      modulesPath: initialModules: args:
> -    filterModules modulesPath (collectStructuredModules unknownModule "" initialModules args);
> +    let
> +      inherit (collectStructuredModules unknownModule "" initialModules args) disabled modules;
> +      isDisabled' = isDisabled modulesPath disabled;
> +    in

These bindings leak during normal operation, as `graph` will not be evaluated.
It might be better to re-run `collectStructuredModules` from scratch in each of the attributes below.

>  evaluation design/refactor analysis purposes

A bit of duplicate computation is ok for that. `graph` should be quick to compute.

If `graph` gets used as part of normal evaluation, we may consider to share the computation of the intermediate results `disabled`, `modules` and `isDisabled'`.
