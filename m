From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyright: repackage using buildNpmPackage
Date: Thu, 18 Apr 2024 13:24:14 +0000
Message-ID: <302680.rc1570747002@nixpkgs.nixlore.dev>
In-Reply-To: <302680.patch.3d95a24d44c3@nixpkgs.nixlore.dev>
References: <302680@nixpkgs.nixlore.dev> <302680.patch.3d95a24d44c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302680#discussion_r1570747002
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyright/package.nix b/pkgs/by-name/py/pyright/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    npmDepsHash = "sha256-63kUhKrxtJhwGCRBnxBfOFXs2ARCNn+OOGu6+fSJey4=";
> +    dontNpmBuild = true;
> +    postPatch = ''
> +      cp ${patchedPackageJSON} ./package.json
> +      cp ${./package-lock.json} ./package-lock.json
> +    '';
> +    installPhase = ''
> +      cp -r . "$out"

```suggestion
      runHook preInstall
      cp -r . "$out"
      runHook postInstall
```
Necessary to avoid `installPhase` hooks being overwritten.
