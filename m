From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sat, 24 Feb 2024 14:26:22 +0000
Message-ID: <283123.rc1501561416@nixpkgs.nixlore.dev>
In-Reply-To: <283123.patch.e76c51f28948@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev> <283123.patch.e76c51f28948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#discussion_r1501561416
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16096,6 +16096,14 @@ with pkgs;
>      bintools = bintoolsDualAs;
>    });
>  
> +  gnatPackages = recurseIntoAttrs (callPackage ./ada-packages.nix { });

Reuse the existing attribute.

```suggestion
  gnatPackages = gnat12Packages
```
