From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Mon, 01 Jul 2024 06:16:24 +0000
Message-ID: <319008.rc1660521196@nixpkgs.nixlore.dev>
In-Reply-To: <319008.rc1660317552@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev> <319008.rc1660317552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#discussion_r1660521196
X-GitHub-Login: GaetanLepage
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

The compute capability is used by the `bindgen_cuda` crate. It gives its value [to the `--architecture` flag](https://github.com/Narsil/bindgen_cuda/blob/a6b0c891be8ebefb55600d46d8a77a358adc3913/src/lib.rs#L246).
