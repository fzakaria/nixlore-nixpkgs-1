From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 20 Mar 2024 11:33:20 +0000
Message-ID: <279952.rc1531928831@nixpkgs.nixlore.dev>
In-Reply-To: <279952.patch.0fa534c40570@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.patch.0fa534c40570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1531928831
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -296,11 +301,14 @@ backendStdenv.mkDerivation (
>  
>      # For each output, create a symlink to it in the out output.
>      # NOTE: We must recreate the out output here, because the setup hook will have deleted it if it was empty.
> +    # TODO: Previously we used `meta.getExe lndir` to get the path to lndir, but that doesn't work under
> +    # cross-compilation -- whatever machinery Nixpkgs uses to get a version built for hostPlatform (so it can run
> +    # during the build) doesn't extend to `meta.getExe`.

Too long and informal, but also I imagine that `getExe ((p: p.__spliced.pkgsBuildHost or p) lndir)` would have the same effect. Naturally `nativeBuildInputs` is the preferred solution
