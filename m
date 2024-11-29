From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: switch to fetchCargoVendor
Date: Fri, 29 Nov 2024 22:54:47 +0000
Message-ID: <359997.rc1863980950@nixpkgs.nixlore.dev>
In-Reply-To: <359997.rc1863871378@nixpkgs.nixlore.dev>
References: <359997@nixpkgs.nixlore.dev> <359997.rc1863871378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359997#discussion_r1863980950
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -24,7 +24,7 @@
>    nix-update-script,
>  
>    cudaPackages,
> -  cudaCapability ? null,
> +  cudaCapability ? config.cudaCapability,

Indeed, and `config.cudaCapabilities` is already used in the current implementation.
I removed this change.
