From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/using/overlays: Use `self` for Nixpkgs functions
Date: Sat, 05 Jul 2025 10:26:43 +0000
Message-ID: <379462.rc2187074536@nixpkgs.nixlore.dev>
In-Reply-To: <379462.patch.ae40a8aabbae@nixpkgs.nixlore.dev>
References: <379462@nixpkgs.nixlore.dev> <379462.patch.ae40a8aabbae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379462#discussion_r2187074536
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
> @@ -51,17 +51,17 @@ self: super:
> [...]
>  }
>  ```
>  
> -The first argument (`self`) corresponds to the final package set. You should use this set for the dependencies of all packages specified in your overlay. For example, all the dependencies of `rr` in the example above come from `self`, as well as the overridden dependencies used in the `boost` override.
> +The first argument (`self`) corresponds to the final package set. You should use this set for the dependencies of all packages specified in your overlay, as well as for any functions that you are not overriding. For example, the `stdenv` dependency of `rr` in the example above, and the `callPackage` function, come from `self`. So does the `python` dependency used in the `boost` override.
>  
> -The second argument (`super`) corresponds to the result of the evaluation of the previous stages of Nixpkgs. It does not contain any of the packages added by the current overlay, nor any of the following overlays. This set should be used either to refer to packages you wish to override, or to access functions defined in Nixpkgs. For example, the original recipe of `boost` in the above example, comes from `super`, as well as the `callPackage` function.
> +The second argument (`super`) corresponds to the result of the evaluation of the previous stages of Nixpkgs. It does not contain any of the packages added by the current overlay, nor any of the following overlays. This set should be used either to refer to packages you wish to override, or to access the old implementation of functions defined in Nixpkgs. For example, the original recipe of `boost` in the above example, comes from `super`.

```suggestion
The second argument (`super`) corresponds to the result of the evaluation of the previous stages of Nixpkgs. It does not contain any of the packages added by the current overlay, nor any of the following overlays. This set should be used either to refer to packages you wish to override, or to access the original implementation of functions defined in Nixpkgs. For example, the original recipe of `boost` in the above example, comes from `super`.
```

old is a bit confusing, imho.

(similar to "original recipe" later in the same sentence)
