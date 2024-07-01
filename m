From: "EricLBuehler" <EricLBuehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Mon, 01 Jul 2024 11:54:29 +0000
Message-ID: <319008.rc1660935550@nixpkgs.nixlore.dev>
In-Reply-To: <319008.rc1660317552@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev> <319008.rc1660317552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#discussion_r1660935550
X-GitHub-Login: EricLBuehler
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

Yeah, I think that's a good idea. Mistral.rs doesn't directly call nvcc as we delegate it to `bindgen_cuda` as @GaetanLepage pointed out. The best way is probably to use some environment variable.
