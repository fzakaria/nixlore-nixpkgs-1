From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.deferredModuleWith: allow specialArgs
Date: Thu, 21 Mar 2024 10:25:43 +0000
Message-ID: <297638.rc1533603329@nixpkgs.nixlore.dev>
In-Reply-To: <297638.patch.1d57563b2151@nixpkgs.nixlore.dev>
References: <297638@nixpkgs.nixlore.dev> <297638.patch.1d57563b2151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297638#discussion_r1533603329
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -674,15 +674,15 @@ rec {
>      # A module to be imported in some other part of the configuration.
>      # `staticModules`' options will be added to the documentation, unlike
>      # options declared via `config`.
> -    deferredModuleWith = attrs@{ staticModules ? [] }: mkOptionType {
> +    deferredModuleWith = attrs@{ staticModules ? [], specialArgs ? {} }: mkOptionType {

These `specialArgs` could be confused for the "normal" `specialArgs` in `evalModules` and `submoduleWith`.
Fundamentally, that's not something that can be supported without doing fixpoint _iteration_ - invoking modules multiple times.
So we should make clear that this is only for documentation. One way to do this is to bundle documentation parameters into its own attribute:

```suggestion
    deferredModuleWith = attrs@{ staticModules ? [], docs ? {} }: mkOptionType {
```

This would be overkill for a single parameter, but another possible documentation parameter is `docs.modules`, which would also only be added while generating docs.

- `config`: config only
- `options`/`staticModules`: config and docs
- `options`/`docs.modules`: docs only

`docs.modules` does not necessarily have to be implemented in this PR.
