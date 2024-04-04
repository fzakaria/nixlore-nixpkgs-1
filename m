From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: in overlays, pull functions from `self`, not `super`
Date: Thu, 04 Apr 2024 14:25:47 +0000
Message-ID: <300416.rc1551790633@nixpkgs.nixlore.dev>
In-Reply-To: <300416.patch.f4f6188db6c0@nixpkgs.nixlore.dev>
References: <300416@nixpkgs.nixlore.dev> <300416.patch.f4f6188db6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300416#discussion_r1551790633
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
> @@ -51,15 +51,15 @@ self: super:
> [...]
> +  rr = self.callPackage ./pkgs/rr {
>      stdenv = self.stdenv_32bit;
>    };
>  }
>  ```
>  
> -The first argument (`self`) corresponds to the final package set. You should use this set for the dependencies of all packages specified in your overlay. For example, all the dependencies of `rr` in the example above come from `self`, as well as the overridden dependencies used in the `boost` override.
> +The first argument (`self`) corresponds to the final package set. You should use this set for the dependencies of all packages specified in your overlay, including any nixpkgs functions. In the example above, `self` provides all the overridden dependencies of `boost` and `rr`, as well as the `callPackage` function.

```suggestion
The first argument (`self`) corresponds to the final package set. You should use this set for the dependencies of all packages specified in your overlay, including any nixpkgs functions. In the example above, `self` provides the Python dependency of Boost.
```
