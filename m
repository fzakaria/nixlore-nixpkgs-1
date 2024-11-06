From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Wed, 06 Nov 2024 12:40:06 +0000
Message-ID: <303849.rc1830954097@nixpkgs.nixlore.dev>
In-Reply-To: <303849.patch.2acca93befe5@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.patch.2acca93befe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1830954097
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

Why not allow this if it is well-defined semantically? Otherwise, it would be a breaking change:

```
❯ nom-build default.nix -A pkgsCross.mingwW64.hello
Finished at 13:39:42 after 0s
/nix/store/7k2v0zk1f3aypihalihygm6bzcly8v38-hello-x86_64-w64-mingw32-2.12.1
❯ nom-build default.nix -A pkgsCross.mingwW64.pkgsCross.mingwW64.hello
Finished at 13:39:31 after 0s
/nix/store/7k2v0zk1f3aypihalihygm6bzcly8v38-hello-x86_64-w64-mingw32-2.12.1
```
