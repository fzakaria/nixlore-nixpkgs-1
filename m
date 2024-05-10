From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.rsbml: fix build
Date: Fri, 10 May 2024 13:48:01 +0000
Message-ID: <305638.rc1596777382@nixpkgs.nixlore.dev>
In-Reply-To: <305638.patch.eff3d8d3591e@nixpkgs.nixlore.dev>
References: <305638@nixpkgs.nixlore.dev> <305638.patch.eff3d8d3591e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305638#discussion_r1596777382
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsbml/package.nix b/pkgs/by-name/li/libsbml/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    bzip2.dev
> +    libxml2
> +  ];
> +
> +  # libSBML doesn't always make use of pkg-config
> +  cmakeFlags = [
> +    "-DLIBXML_INCLUDE_DIR=${lib.getDev libxml2}/include/libxml2"
> +    "-DLIBXML_LIBRARY=${lib.getLib libxml2}/lib/libxml2.so"

```suggestion
    "-DLIBXML_LIBRARY=${lib.getLib libxml2}/lib/libxml2${stdenv.hostPlatform.extensions.sharedLibrary}"
```
I think this should resolve the darwin issues.
