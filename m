From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sun, 01 Dec 2024 10:46:13 +0000
Message-ID: <359984.rc1864820326@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc1864813612@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc1864813612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1864820326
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

pushed [a commit] implementing this proposal, I think I'm happy with it.

[a commit]: https://github.com/NixOS/nixpkgs/pull/359984/commits/57b51d0d10e0abacda9e994e616d057b4ffcfbbd
