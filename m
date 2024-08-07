From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw-minecraft: merge glfw-wayland-minecraft into glfw
Date: Wed, 07 Aug 2024 03:21:10 +0000
Message-ID: <310073.rc1706329347@nixpkgs.nixlore.dev>
In-Reply-To: <310073.patch.8dce7dafcf03@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev> <310073.patch.8dce7dafcf03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073#discussion_r1706329347
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20522,10 +20522,14 @@ with pkgs;
> [...]
>    glfw = glfw3;
> -  glfw-wayland-minecraft = callPackage ../development/libraries/glfw/3.x-wayland-minecraft.nix {};
>    glfw2 = callPackage ../development/libraries/glfw/2.x.nix { };
> -  glfw3 = callPackage ../development/libraries/glfw/3.x.nix {
> +
> +  glfw3 = callPackage ../by-name/gl/glfw3/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa Kernel;
> +  };

```suggestion
```
We could probably use the darwin scope directly in the expression, as most packages in pkgs/by-name don't handle `darwin.apple_sdk` in this way anymore
