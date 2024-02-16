From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Fri, 16 Feb 2024 19:50:53 +0000
Message-ID: <288841.rc1492923472@nixpkgs.nixlore.dev>
In-Reply-To: <288841.patch.c3083158d345@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.patch.c3083158d345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1492923472
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7632,6 +7632,10 @@ with pkgs;
>  
>    dub = callPackage ../development/tools/build-managers/dub { };
>  
> +  buildDubPackage = callPackage ../build-support/dlang/builddubpackage { };
> +  makeDubDep = callPackage ../build-support/dlang/makedubdep { };
> +  dub-to-nix = callPackage ../build-support/dlang/dub-to-nix { };
> +

The `pkgs/by-name` failure is a bit unfortunate, because only `dub-to-nix` of these is a package, and as such would have to be in `pkgs/by-name`.

I also recommend creating an attribute set for these instead:

```suggestion
  dubSupport = callPackages ../build-support/dlang/dub-support.nix { };

```
