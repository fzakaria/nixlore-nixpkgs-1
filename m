From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Tue, 22 Jul 2025 03:04:43 +0000
Message-ID: <406568.rc2220908608@nixpkgs.nixlore.dev>
In-Reply-To: <406568.patch.d43affbd43c3@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.patch.d43affbd43c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2220908608
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
> @@ -95,6 +95,36 @@ self: super: {
> [...]
> +  # that target system. For example, `pkgsForCudaArch.sm_90a.python3Packages.torch` refers to PyTorch built for the
> +  # Hopper architecture, leveraging architecture-specific features.
> +  # NOTE: Not every package set is supported on every architecture!
> +  # See `Using pkgsForCudaArch` in doc/languages-frameworks/cuda.section.md for more information.
> +  pkgsForCudaArch = lib.listToAttrs (
> +    lib.map (cudaCapability: {
> +      name = self._cuda.lib.mkRealArchitecture cudaCapability;
> +      value = nixpkgsFun {

Another remembrance: prior to introduction of `pkgsRocm` the idea was to make `nixpkgsFun` public, and that too might be helpful with the separation into layers, in particular with moving `pkgsRocm` and `pkgsCuda*` from `stages` to the level of `all-packages.nix`
