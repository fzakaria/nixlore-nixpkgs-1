From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.functionTo: preserve functionArgs
Date: Sat, 01 Mar 2025 22:02:04 +0000
Message-ID: <386208.rc1976498282@nixpkgs.nixlore.dev>
In-Reply-To: <386208.patch.0de1d1879508@nixpkgs.nixlore.dev>
References: <386208@nixpkgs.nixlore.dev> <386208.patch.0de1d1879508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386208#discussion_r1976498282
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -873,8 +873,13 @@ rec {
> [...]
>        descriptionClass = "composite";
>        check = isFunction;
> -      merge = loc: defs:
> -        fnArgs: (mergeDefinitions (loc ++ [ "<function body>" ]) elemType (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs)).mergedValue;
> +      merge = loc: defs: {
> +        __functionArgs = lib.pipe defs [
> +          (lib.map (fn: lib.functionArgs fn.value))
> +          (lib.zipAttrsWith (_: expectedArgs: !lib.any (x: !x) expectedArgs))

We could apply De Morgan's law here:

```suggestion
          # An argument attribute has a default when it has a default in all function definitions
          (lib.zipAttrsWith (_: expectedArgs: lib.all (x: x) expectedArgs))
```
