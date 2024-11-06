From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Wed, 06 Nov 2024 13:16:24 +0000
Message-ID: <303849.rc1831002380@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1830954097@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1830954097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1831002380
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -176,62 +176,80 @@ let
> [...]
> +    # Nested pkgsCross doesn't make sense fundamentally, because it replaces
> +    # the full crossSystem argument, thus starting "from scratch".
> +    createPackageSet = name: { overlays ? [], ... }@args:
> +      nixpkgsFun (args // {
> +        overlays = [
> +          (self: super: {
> +            "${name}" = super;
> +            pkgsCross = throw "Nested pkgsCross not allowed.";

I agree. The following example should NOT produce the same hashes:

```
❯ nix-build default.nix -A pkgsCross.aarch64-multiplatform.pkgsCross.gnu64.hello
/nix/store/qdaj356l85gyahgvlwmj9g955pkpsfgv-hello-2.12.1
❯ nix-build default.nix -A hello
/nix/store/qdaj356l85gyahgvlwmj9g955pkpsfgv-hello-2.12.1
```

(Well, actually that should have been clear from the example above already.. :-) )
