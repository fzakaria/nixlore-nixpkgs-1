From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Fri, 14 Mar 2025 17:38:35 +0000
Message-ID: <375212.rc1996005418@nixpkgs.nixlore.dev>
In-Reply-To: <375212.patch.76e6a5cce4dc@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev> <375212.patch.76e6a5cce4dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#discussion_r1996005418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
> @@ -174,7 +181,10 @@ let
>        })
>        // {
>          home = jdk;
> -      };
> +      }
> +      // (lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +        bundle = "${jdk}/Library/Java/JavaVirtualMachines/zulu-${lib.versions.major version}.jdk";
> +      });

```suggestion
      // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
        bundle = "${jdk}/Library/Java/JavaVirtualMachines/zulu-${lib.versions.major version}.jdk";
      };
```
