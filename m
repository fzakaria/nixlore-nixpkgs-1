From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] `devShellTools`: add environment functions
Date: Fri, 19 Jul 2024 00:48:07 +0000
Message-ID: <324789.rc1683637414@nixpkgs.nixlore.dev>
In-Reply-To: <324789.patch.b5389e2ae9ce@nixpkgs.nixlore.dev>
References: <324789@nixpkgs.nixlore.dev> <324789.patch.b5389e2ae9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324789#discussion_r1683637414
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dev-shell-tools/tests/default.nix b/pkgs/build-support/dev-shell-tools/tests/default.nix
> @@ -4,11 +4,33 @@
> [...]
> +    let
> +      tests = {
> +        inherit (nixosTests) docker-tools-nix-shell;
> +      };
> +    in
> +    if stdenv.hostPlatform.system == "x86_64-linux" then tests else
> +      mapAttrs (k: v: emptyFile) tests
> +  );

I think this check can be removed if we use `runTest` instead of `runTestOn`.

```suggestion
  # nix-build -A tests.devShellTools.nixos
  nixos = nixosTests.docker-tools-nix-shell;
```
