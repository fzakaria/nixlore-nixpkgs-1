From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Sun, 30 Jun 2024 22:10:42 +0000
Message-ID: <319008.rc1660317552@nixpkgs.nixlore.dev>
In-Reply-To: <319008.patch.e02af181fc6d@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev> <319008.patch.e02af181fc6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#discussion_r1660317552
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

@EricLBuehler it's very convenient to have you here 🙃 Do you think it could be possible to pass a _list_ of gencodes through mistral-rs' build rules to nvcc, instead of just a single architecture? In Nixpkgs the user configures the expected cuda architectures globally as a list, but @GaetanLepage's current solution is to pick the oldest of the requested architectures and hope that the PTX code is included in the output.
