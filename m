From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 17:48:16 +0000
Message-ID: <299049.rc1567743452@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.fc7d8b347a6d@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.fc7d8b347a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567743452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pymeshlab/default.nix b/pkgs/applications/graphics/pymeshlab/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    substituteInPlace src/meshlab/src/external/levmar.cmake \
> +      --replace-fail '$'{LEVMAR_LINK} ${levmar.src} \
> +      --replace-warn "MD5 ''${LEVMAR_MD5}" ""
> +    substituteInPlace src/meshlab/src/external/ssynth.cmake \
> +      --replace-fail '$'{SSYNTH_LINK} ${structuresynth.src} \
> +      --replace-warn "MD5 ''${SSYNTH_MD5}" ""
> +    export cmakeFlags="cmakeFlags
> +      -DCMAKE_INSTALL_PREFIX=$out/${python3Packages.python.sitePackages}/${finalAttrs.pname}

```suggestion
      -DCMAKE_INSTALL_PREFIX=$out/${python3Packages.python.sitePackages}/pymeshlab
```
the python package name is independent of pname
