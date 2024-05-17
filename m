From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plymouth-matrix-theme: init at 0.1.0-unstable-19-02-2017
Date: Fri, 17 May 2024 15:44:24 +0000
Message-ID: <312459.rc1605216476@nixpkgs.nixlore.dev>
In-Reply-To: <312459.patch.faf799b9d200@nixpkgs.nixlore.dev>
References: <312459@nixpkgs.nixlore.dev> <312459.patch.faf799b9d200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312459#discussion_r1605216476
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth-matrix-theme/package.nix b/pkgs/by-name/pl/plymouth-matrix-theme/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rm README.rst LICENSE Makefile
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share/plymouth/themes/matrix
> +    cp * $out/share/plymouth/themes/matrix
> +    find $out/share/plymouth/themes/ -name \*.plymouth -exec sed -i "s@\/usr\/@$out\/@" {} \;
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/plymouth/themes/matrix
    cp * $out/share/plymouth/themes/matrix
    find $out/share/plymouth/themes/ -name \*.plymouth -exec sed -i "s@\/usr\/@$out\/@" {} \;
    runHook postInstall
  '';
```
Whenever overwriting the `installPhase` directly, install hooks are necessary.
