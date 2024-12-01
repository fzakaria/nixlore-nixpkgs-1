From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sun, 01 Dec 2024 10:22:18 +0000
Message-ID: <359984.rc1864813612@nixpkgs.nixlore.dev>
In-Reply-To: <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1864813612
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -346,10 +346,16 @@ in
> [...]
> +      recurseIntoDirectory = f: { newScope, ... }@args:
> +        lib.recurseIntoAttrset (lib.makeScope newScope (self:
> +          f (args // {
> +            inherit (self) callPackage newScope;
> +          })
> +        ));
> +      directory = ./my-packages;
>        }

Given this is a common-enough usecase, we could make it the default `recurseIntoDirectory` function when `newScope` is provided.

On one hand I'm a bit leery of it being “too much magic,” but on the other hand it is a common usecase, and many copies of that function spread all over the place would introduce more maintenance burden.
