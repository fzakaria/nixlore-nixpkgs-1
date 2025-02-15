From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Sat, 15 Feb 2025 16:11:34 +0000
Message-ID: <382125.rc1957148233@nixpkgs.nixlore.dev>
In-Reply-To: <382125.patch.ae996a9b3b6e@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.patch.ae996a9b3b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1957148233
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -303,6 +305,9 @@ let
>          ++ optionals (attrs ? pythonRelaxDeps || attrs ? pythonRemoveDeps) [
>            pythonRelaxDepsHook
>          ]
> +        ++ optionals relaxBuildDeps [
> +          pythonRelaxBuildDepsHook

Dynamically toggling `__structuredAttrs` based on the relaxing attributes would be very surprising. I prefer throwing an error if the hook is invoked an `__structuredAttrs` is false.

```suggestion
          (
            lib.throwIf
              (! finalAttrs.__structuredAttrs or false)
              "${finalAttrs.pname or finalAttrs.name}: pythonRelaxBuildDepsHook requires __structuredAttrs = true."
              pythonRelaxBuildDepsHook
          )
```
