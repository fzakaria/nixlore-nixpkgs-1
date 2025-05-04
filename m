From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carto: remove orphaned symlinks
Date: Sun, 04 May 2025 12:05:14 +0000
Message-ID: <404008.rc2072599719@nixpkgs.nixlore.dev>
In-Reply-To: <404008.patch.4183f9bf1f7e@nixpkgs.nixlore.dev>
References: <404008@nixpkgs.nixlore.dev> <404008.patch.4183f9bf1f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404008#discussion_r2072599719
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carto/package.nix b/pkgs/by-name/ca/carto/package.nix
> @@ -19,6 +19,11 @@ buildNpmPackage rec {
>  
>    dontNpmBuild = true;
>  
> +  postInstall = ''
> +    # removing broken symlinks
> +    find $out -xtype l -exec unlink {} \;

It's good practice to quote all bash variables.
```suggestion
    find "$out" -xtype l -exec unlink {} \;
```
