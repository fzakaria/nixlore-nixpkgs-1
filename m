From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Tue, 03 Sep 2024 20:01:46 +0000
Message-ID: <302959.rc1742615690@nixpkgs.nixlore.dev>
In-Reply-To: <302959.patch.e792a4370cc0@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.patch.e792a4370cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1742615690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/kernel.nix b/pkgs/by-name/et/ethercat/kernel.nix
> @@ -0,0 +1,199 @@
> [...]
> +  );
> +
> +  supportedDrivers = deviceKernelCompatabilities.${kernelVersionMajorMinor};
> +in
> +stdenv.mkDerivation (
> +  finalAttrs:
> +  (
> +    with pkgs.ethercat;

We do not want to use with's over such a large scope
