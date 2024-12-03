From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Tue, 03 Dec 2024 10:30:06 +0000
Message-ID: <359898.rc1867458863@nixpkgs.nixlore.dev>
In-Reply-To: <359898.rc1866803026@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev> <359898.rc1866803026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#discussion_r1867458863
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -306,53 +306,78 @@ in
> [...]
> -
> -        Type: `Path -> AttrSet -> a`
> +    # Type
>  
> -      `directory`
> +    ```
> +    packagesFromDirectoryRecursive :: {
> +      callPackage :: Path -> {} -> a,

The empty attrset; `Path -> {} -> a` is a supertype of  `Path -> Attrset -> a`, which is (closer to) `pkgs.callPackage`'s type.

In other words, the type annotation ~~guarantees~~ promises that `packagesFromDirectoryRecursive` will only ever invoke `callPackage _ {}`.
