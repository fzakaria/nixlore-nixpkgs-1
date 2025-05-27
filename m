From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Tue, 27 May 2025 10:28:25 +0000
Message-ID: <401753.rc2108823992@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2072459474@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2072459474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2108823992
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "gz-math";
> +    tag = "gz-math${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
> +    hash = "sha256-E7u3EtpqNLvcqI5ycezwwAlbVHM3JdqeyLFWYlEaOYo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gz-cmake

> Add a corresponding Python package that uses `pkgs.gz-math` with `toPythonModule` to create the module for you

this produces:
```sh
error:
       … while evaluating a branch condition
         at /nix/store/5wmk97bxd7fpinbacamck1c36ll22c4j-source/pkgs/development/interpreters/python/passthrufun.nix:42:13:
           41|             name: value:
           42|             if lib.isDerivation value then
             |             ^
           43|               lib.extendDerivation (

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/5wmk97bxd7fpinbacamck1c36ll22c4j-source/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /nix/store/5wmk97bxd7fpinbacamck1c36ll22c4j-source/pkgs/development/python-modules/gz-math/default.nix:40:13:
           39|   # Inherit tests from the main package
           40|   doCheck = gz-math.doCheck or false;
```
