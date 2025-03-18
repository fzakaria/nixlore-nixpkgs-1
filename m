From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Tue, 18 Mar 2025 14:22:54 +0000
Message-ID: <359984.rc2001178033@nixpkgs.nixlore.dev>
In-Reply-To: <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r2001178033
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -372,46 +369,59 @@ in
> [...]
> +          } else throw ''
> +            lib.filesystem.packagesFromDirectoryRecursive: Unsupported file type ${type} at path ${toString path}
> +          ''
> +        ) (builtins.readDir directory);
> +    in
>      {
>        callPackage,
> +      newScope ? throw "lib.packagesFromDirectoryRecursive: newScope wasn't passed in args",

nit: can we default to the newScope from callPackage?

```suggestion
      newScope ? (callPackage ({ newScope }: { inherit newScope; }) { }).newScope,
```
