From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 04 Apr 2024 21:25:14 +0000
Message-ID: <301416.rc1552467146@nixpkgs.nixlore.dev>
In-Reply-To: <301416.patch.7a66dcf83f94@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.patch.7a66dcf83f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1552467146
X-GitHub-Login: SomeoneSerge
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

```suggestion
    # Pkg-config's setup hook expects configuration files in $out/share/pkgconfig
```
