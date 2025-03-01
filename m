From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.functionTo: preserve functionArgs
Date: Sat, 01 Mar 2025 22:03:30 +0000
Message-ID: <386208.rc1976498554@nixpkgs.nixlore.dev>
In-Reply-To: <386208.patch.0de1d1879508@nixpkgs.nixlore.dev>
References: <386208@nixpkgs.nixlore.dev> <386208.patch.0de1d1879508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386208#discussion_r1976498554
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -873,8 +873,13 @@ rec {
>        description = "function that evaluates to a(n) ${optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType}";
>        descriptionClass = "composite";
>        check = isFunction;
> -      merge = loc: defs:
> -        fnArgs: (mergeDefinitions (loc ++ [ "<function body>" ]) elemType (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs)).mergedValue;
> +      merge = loc: defs: {
> +        __functionArgs = lib.pipe defs [

Could you rephrase this without the `pipe` call?
That will save a number of list allocations and not strictly necessary function calls in the definition of `pipe`.
(Wouldn't matter for individual call sites, but we try to keep the module system as quickly interpreted as it reasonably can.)
