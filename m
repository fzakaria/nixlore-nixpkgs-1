From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyright: repackage using buildNpmPackage
Date: Thu, 18 Apr 2024 13:25:03 +0000
Message-ID: <302680.rc1570748623@nixpkgs.nixlore.dev>
In-Reply-To: <302680.patch.3d95a24d44c3@nixpkgs.nixlore.dev>
References: <302680@nixpkgs.nixlore.dev> <302680.patch.3d95a24d44c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302680#discussion_r1570748623
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyright/package.nix b/pkgs/by-name/py/pyright/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    ln -s ${pyright-internal}/node_modules ../pyright-internal/node_modules
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
`nested with` is discouraged for causing issues in static analysis
