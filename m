From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Tue, 03 Dec 2024 14:29:08 +0000
Message-ID: <359984.rc1867826392@nixpkgs.nixlore.dev>
In-Reply-To: <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1867826392
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -306,106 +309,145 @@ in
> [...]
> +      defaultPath = append directory "package.nix";
>      in
> -    packagesFromDirectory directory;
> +    if pathIsRegularFile defaultPath then
> +      # if `${directory}/package.nix` exists, call it directly
> +      callPackage defaultPath {}
> +    else let
> +      processDir = { callPackage, ... }@newArgs:

The documentation and documentation don't agree: `recurseIntoDirectory` cannot modify the `directory` argument, as `processDir` captures it from the `packagesFromDirectory` call.  I can't see a reason to modify it, but for consistency's sake:

```suggestion
      processDir = { callPackage, directory, ... }@newArgs:
```
