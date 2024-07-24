From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: fix Darwin builds
Date: Wed, 24 Jul 2024 04:03:12 +0000
Message-ID: <324137.rc1689074905@nixpkgs.nixlore.dev>
In-Reply-To: <324137.patch.ba16633fea5a@nixpkgs.nixlore.dev>
References: <324137@nixpkgs.nixlore.dev> <324137.patch.ba16633fea5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324137#discussion_r1689074905
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -31,8 +31,17 @@ let
> [...]
>      };
> +
> +    # Can remove once the `register` keyword is removed from source files
> +    # Configure overwrites CXXFLAGS so patch it in the Makefile
> +    postConfigure = lib.optionalString stdenv.cc.isClang ''
> +      substituteInPlace Makefile \
> +        --replace-fail "CXXFLAGS = " "CXXFLAGS = -std=c++14 "
> +    '';

```suggestion
    env.CXXFLAGS = "-std=c++14"
```
