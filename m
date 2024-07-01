From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Mon, 01 Jul 2024 11:50:44 +0000
Message-ID: <319008.rc1660931395@nixpkgs.nixlore.dev>
In-Reply-To: <319008.rc1660317552@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev> <319008.rc1660317552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#discussion_r1660931395
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +    (acceleration == "cuda") || (config.cudaSupport && acceleration == null);
> +
> +  minRequiredCudaCapability = "6.1"; # build fails with 6.0
> +  inherit (cudaPackages.cudaFlags) cudaCapabilities;
> +  cudaCapabilityString =
> +    if cudaCapability == null then
> +      (builtins.head (
> +        (builtins.filter (cap: lib.versionAtLeast cap minRequiredCudaCapability) cudaCapabilities)

@GaetanLepage Out of scope for the PR, but we could try burning the gencode flags into `NVCC_APPEND_FLAGS`, i.e. we'd tell nvcc to build fatbins without the rust component even noticing
