From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.packagesFromDirectoryRecursive: refactor (v2)
Date: Wed, 11 Dec 2024 11:38:23 +0000
Message-ID: <361424.rc1879975642@nixpkgs.nixlore.dev>
In-Reply-To: <361424.patch.065b48084f27@nixpkgs.nixlore.dev>
References: <361424@nixpkgs.nixlore.dev> <361424.patch.065b48084f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361424#discussion_r1879975642
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -361,51 +364,28 @@ in
> [...]
> +      inherit (lib.path) append;
> +      defaultPath = append directory "package.nix";
>      in
> -    packagesFromDirectory directory;
> +    if pathIsRegularFile defaultPath then
> +      # if `${directory}/package.nix` exists, call it directly
> +      callPackage defaultPath {}
> +    else lib.concatMapAttrs (name: type:

```suggestion
    else concatMapAttrs (name: type:
```

And add `concatMapAttrs` to the import list at the top. A bit annoying, but this is the standard to keep `lib` more performant.
