From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw-minecraft: merge glfw-wayland-minecraft into glfw
Date: Tue, 28 May 2024 08:50:19 +0000
Message-ID: <310073.rc1616846864@nixpkgs.nixlore.dev>
In-Reply-To: <310073.patch.8dce7dafcf03@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev> <310073.patch.8dce7dafcf03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073#discussion_r1616846864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20954,11 +20954,15 @@ with pkgs;
> [...]
> +  glfw-minecraft = glfw3-minecraft;
>    glfw2 = callPackage ../development/libraries/glfw/2.x.nix { };
> -  glfw3 = callPackage ../development/libraries/glfw/3.x.nix {
> +  glfw3 = callPackage ../by-name/gl/glfw3/package.nix {
>      inherit (darwin.apple_sdk.frameworks) Carbon Cocoa Kernel OpenGL;
>    };
> +  glfw3-minecraft = callPackage ../by-name/gl/glfw3/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa Kernel OpenGL;

We should probably drop this and just take darwin as an input
