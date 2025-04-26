From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Sat, 26 Apr 2025 18:41:01 +0000
Message-ID: <390952.rc2061540412@nixpkgs.nixlore.dev>
In-Reply-To: <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2061540412
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -127,10 +127,11 @@ let
>        # When extended with extendModules or moduleType, a fresh instance of
>        # this module is used, to avoid conflicts and allow chaining of
>        # extendModules.
> -      internalModule = rec {
> +      # Cannot use 'config' here. This causes infinite recursion.

This statement is too broad.
Depending on how we define "here", it's either always true everywhere: a module like `{ config, ... }: builtins.seq config { ... }` never works.
If you mean anything else you'd have to be precise about it. It's probably fine to refer to `config` in an option `description`, for example.
I general I think it's tempting to put comments describing discoveries about strictness all over the place, but they're tricky to get right, and usually not all that relevant.

```suggestion
```
