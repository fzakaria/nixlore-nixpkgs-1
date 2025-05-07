From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 21:04:14 +0000
Message-ID: <404973.rc2078490272@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2078390336@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2078390336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078490272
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

> However, I'm still skeptical about reflecting the layout of the manifests: I'd just make this a single flat pkgs/development/cuda-modules/overrides. This would clearly suggest: if you want to modify the behaviour of cudaPackages.${name}, add/edit overrides/${name}.nix

I'll make `fixups` flat.

I'm hesitant to call them overrides given the term seems a bit overloaded. I want to make clear that a `fixup` is an expression which is `callPackage`'d and then provided to a package's `overrideAttrs` attribute.

See https://github.com/ConnorBaker/cuda-packages/blob/main/doc/language-frameworks/cuda.section.md#configuring-cuda-package-sets-cuda-configuring-cuda-package-sets and https://github.com/ConnorBaker/cuda-packages/blob/main/doc/language-frameworks/cuda.section.md#creating-cuda-package-sets-cuda-creating-cuda-package-sets for what modifying or creating the package set would look like. I need to make it easy to do so out-of-tree, thus passing the `fixups` and `manifests` as `callPackage` arguments in `pkgs/top-level/cuda-packages.nix` vs. reading from the directory in the construction of each package set.

> Is that a problem?

Ah, just wanted to make it clear that they must use the scope's `callPackage`.
