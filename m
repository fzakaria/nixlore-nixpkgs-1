From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialindex: 1.9.3 -> 2.0.0
Date: Sat, 08 Jun 2024 12:43:41 +0000
Message-ID: <318245.rc1632038323@nixpkgs.nixlore.dev>
In-Reply-To: <318245.patch.9bea4168bc46@nixpkgs.nixlore.dev>
References: <318245@nixpkgs.nixlore.dev> <318245.patch.9bea4168bc46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318245#discussion_r1632038323
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialindex/default.nix b/pkgs/development/libraries/libspatialindex/default.nix
> @@ -1,29 +1,20 @@
> [...]
> -    })
> -  ];
> -
>    nativeBuildInputs = [ cmake ];
>  
>    cmakeFlags = [
> -    "-DSIDX_BUILD_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
> +    "-DBUILD_TESTING=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"

```suggestion
    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
```
