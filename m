From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 20:07:36 +0000
Message-ID: <404973.rc2078401354@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2078390336@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2078390336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078401354
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/fixups/default.nix b/pkgs/development/cuda-modules/fixups/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +in
> +foldlAttrs (
> +  acc: fileName: fileType:
> +  acc
> +  // optionalAttrs (fileType == "directory") {
> +    ${fileName} = mkFixups (./. + "/${fileName}");
> +  }
> +) { } (readDir ./.)

I had considered that, but I like the grouping a lot because tells us where a package comes from and it mirrors the structure of `manifests`: https://github.com/ConnorBaker/cuda-packages/tree/main/pkgs/development/cuda-modules/manifests.

EDIT: More words.

These fixups need to be `callPackage`'d by the final CUDA package set scope. What I've currently got in mind involves keeping `fixups` as an attribute set of attribute sets where the values are file paths: https://github.com/ConnorBaker/cuda-packages/blob/7731ebdf397c5ce123571abf2dc41ebac86237d3/pkgs/top-level/cuda-packages.nix#L17. Since it depends only on `lib`, we can benefit from the import cache.

I guess I could use `packagesFromDirectoryRecursive` to handle the actual traversal, but we'd need to replace the `callPackage` argument with something like `lib.const` (so it takes the path and an empty attribute set and returns the path) and potentially change the `newScope` argument.
