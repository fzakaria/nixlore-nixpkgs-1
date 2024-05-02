From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.phunspell: init at 0.1.6
Date: Thu, 02 May 2024 05:18:56 +0000
Message-ID: <308344.rc1587072829@nixpkgs.nixlore.dev>
In-Reply-To: <308344.patch.a3897417a42b@nixpkgs.nixlore.dev>
References: <308344@nixpkgs.nixlore.dev> <308344.patch.a3897417a42b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308344#discussion_r1587072829
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phunspell/default.nix b/pkgs/development/python-modules/phunspell/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-deprecation-warnings.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/dvwright/phunspell/pull/2.patch";
> +      hash = "sha256-uEgMKqtvBn+/xE7Qp2sMpoADm0+NnuCDKA8UEBo/2uA=";
> +    })

```suggestion
    (fetchpatch {
      name = "fix-package-data-warning.patch";
      url = "https://github.com/dvwright/phunspell/commit/70a0ee8af8442797e03916cea31637c21e6d32d9.patch";
      hash = "sha256-qBVZAHlM4JUXbSYX1bgLFlMmLcK1V6K+lrVthIzGYvU=";
    })
    (fetchpatch {
      name = "replace-deprecated-option.patch";
      url = "https://github.com/dvwright/phunspell/commit/331c593b486cebe1a9b72befa568de9b51033f15.patch";
      hash = "sha256-CUBtDmRV4Da5i+DpeQnOaPXhUN1DBGxUVyRg7bX+Jj8=";
    })
```

using the commits directly here would be safer, as the content of `#2` could change at a later time
