From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.conduit[-mpi]: init at 0.9.3
Date: Wed, 19 Mar 2025 21:41:01 +0000
Message-ID: <391333.rc2004349976@nixpkgs.nixlore.dev>
In-Reply-To: <391333.patch.0d2317831379@nixpkgs.nixlore.dev>
References: <391333@nixpkgs.nixlore.dev> <391333.patch.0d2317831379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391333#discussion_r2004349976
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conduit/default.nix b/pkgs/development/python-modules/conduit/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +          "'-j2'" \
> +          "f'-j{os.environ.get(\"NIX_BUILD_CORES\")}'"
> +    ''
> +    + lib.optionalString mpiSupport ''
> +      substituteInPlace setup.py \
> +        --replace-fail \
> +          "cmake_args = [" \
> +          "cmake_args = ['${mpiCmakeFlags}', "

What about?

```suggestion
          "cmake_args = ['$cmakeFlags', "
```

(Obviously this won't work verbatim, but the general idea)
