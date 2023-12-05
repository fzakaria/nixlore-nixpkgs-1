From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 05 Dec 2023 00:45:19 +0000
Message-ID: <270537.rc1414704901@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1414699234@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1414699234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1414704901
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -154,4 +166,162 @@ in
> [...]
> +    Type:
> +      packagesFromDirectory :: (Path -> AttrSet -> Package) -> Path -> AttrSet
> +  */
> +  packagesFromDirectory =
> +    # `pkgs.callPackage`
> +    callPackage:
> +    # The directory to read package files from
> +    directory:

Oh, and also, have the attribute set ignore extra arguments (for forward compatibility), also the same as `pkgs.haskell.lib.packagesFromDirectory`:

```nix
{ callPackage, directory, ... }:
```
