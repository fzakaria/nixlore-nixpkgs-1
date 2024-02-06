From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javaPackages.mavenfod: drop
Date: Tue, 06 Feb 2024 10:54:31 +0000
Message-ID: <286154.rc1479579807@nixpkgs.nixlore.dev>
In-Reply-To: <286154.patch.c2b359cd1fad@nixpkgs.nixlore.dev>
References: <286154@nixpkgs.nixlore.dev> <286154.patch.c2b359cd1fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286154#discussion_r1479579807
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -10,10 +10,8 @@ let
>    openjfx20 = callPackage ../development/compilers/openjdk/openjfx/20.nix { };
>    openjfx21 = callPackage ../development/compilers/openjdk/openjfx/21.nix { };
>  
> -  mavenfod = pkgs.maven.buildMavenPackage;
> -

I think mavenfod needs to be aliased.

```nix
  mavenfod = throw "'mavenfod' is renamed to/replaced by 'maven.buildMavenPackage'";
```
