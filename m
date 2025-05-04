From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carto: remove orphaned symlinks
Date: Sun, 04 May 2025 13:50:49 +0000
Message-ID: <404008.rc2072623783@nixpkgs.nixlore.dev>
In-Reply-To: <404008.patch.4183f9bf1f7e@nixpkgs.nixlore.dev>
References: <404008@nixpkgs.nixlore.dev> <404008.patch.4183f9bf1f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404008#discussion_r2072623783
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
> +    # Remove broken symlinks
> +    find "$out" -xtype l -exec unlink {} \;

`find` can delete things on its own, no need for `unlink`.
I also suggest only searching for files in `$out/lib/node_modules` instead of in all of `$out`. I think this is better because we only expect dangling symlinks in this directory and if any other symlinks get broken outside of this directory in a future update, it would be nice to be alerted in this case.
```suggestion
    find "$out/lib/node_modules" -xtype l -delete
```
