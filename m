From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 20:01:47 +0000
Message-ID: <404973.rc2078390336@nixpkgs.nixlore.dev>
In-Reply-To: <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078390336
X-GitHub-Login: SomeoneSerge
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

Is there much value to putting `cuda/cuda_nvcc.nix` and `cudnn/cudnn.nix` into per-distribution directories? The final `cudaPackages` are flat. We could as well start making everything flat, and this then becomes another `packagesFromDirectoryRecursive`
