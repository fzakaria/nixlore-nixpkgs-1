From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Wed, 13 Dec 2023 19:38:47 +0000
Message-ID: <270537.rc1425803970@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1421846411@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1421846411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1425803970
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +159,131 @@ in
> [...]
> +
> +    In particular:
> +    - `.nix` files are returned with the `.nix` extension removed.
> +    - Other files are ignored.
> +    - If a directory contains a `package.nix`, the directory name is used as
> +      the package name.
> +    - Otherwise, directories are recursively traversed.
> +

Ah yeah that works, though it can easily trip up people when they start out with
```
nested
├── a.nix
└── b.nix
```

But then add a `package.nix`, and suddenly the output structure changes, ignoring the other files.

However, if it's not a nested package set, `package.nix` does actually work just fine to declare `package` in the current implementation! It might make sense to flip around the recursion to make this consistent, such that if the `directory` itself contains a `package.nix`, it turns into a single package, not a set.

But generally this is another reason why nested package sets aren't great..
