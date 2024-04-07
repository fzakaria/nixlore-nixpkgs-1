From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Sun, 07 Apr 2024 16:20:44 +0000
Message-ID: <301416.rc1555005088@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1552467146@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1552467146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1555005088
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -137,44 +149,43 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
> +    fetchurl {
> +      url = "https://developer.download.nvidia.com/compute/${redistName}/redist/${relative_path}";
> +      inherit sha256;
> +    }
> +  ) (redistribRelease.${redistArch} or null);
>  
> +  postPatch =
> +    # Remove the FHS directory structure.

Good fix; will be included in latest.
