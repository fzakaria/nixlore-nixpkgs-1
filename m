From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Sat, 15 Feb 2025 18:59:42 +0000
Message-ID: <381975.rc1957174851@nixpkgs.nixlore.dev>
In-Reply-To: <381975.patch.28d75e82baa6@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.patch.28d75e82baa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1957174851
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -1,51 +1,67 @@
> [...]
> -    })
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src;
> +    hash = "sha256-nU4xZn9NPd7NgexiaNYLdo4BCbH98duZ07XYeUiceP0=";
> +  };
> +
> +  nativeCheckInputs = [
> +    python3Packages.pytestCheckHook

Some of upstream's CI mentions `unittest`, however adding `unittestCheckPhase` didn't seem to run any additional tests:

```
Executing unittestCheckPhase
unittest flags: ''

----------------------------------------------------------------------
Ran 0 tests in 0.000s

NO TESTS RAN
```

The docs also mention:

> `pytest` is compatible with `unittest`, so in most cases you can use `pytestCheckHook` instead [of `unittestCheckPhase`].
