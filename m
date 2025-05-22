From: "nicodemus26" <nicodemus26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] niimprint: init at 0.1.0
Date: Thu, 22 May 2025 00:26:16 +0000
Message-ID: <409562.rc2101395272@nixpkgs.nixlore.dev>
In-Reply-To: <409562.rc2101269573@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev> <409562.rc2101269573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562#discussion_r2101395272
X-GitHub-Login: nicodemus26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/niimprint/default.nix b/pkgs/applications/printing/niimprint/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "niimprint";
> +  version = "0.1.0"; # Keep in sync with pyproject.toml
> +

This causes a build error:
```
nix-build . -A pkgs.niimprint
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/nicodemus/src/nixpkgs/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /home/nicodemus/src/nixpkgs/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: assertion '((pyproject != null) -> (format == null))' failed
       at /home/nicodemus/src/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:218:9:
          217|       format' =
          218|         assert (pyproject != null) -> (format == null);
             |         ^
          219|         if pyproject != null then

```
