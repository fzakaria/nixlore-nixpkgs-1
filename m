From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: fix noBrokenSymlinks
Date: Sun, 09 Feb 2025 18:04:06 +0000
Message-ID: <380532.rc1948161075@nixpkgs.nixlore.dev>
In-Reply-To: <380532.rc1948146932@nixpkgs.nixlore.dev>
References: <380532@nixpkgs.nixlore.dev> <380532.rc1948146932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380532#discussion_r1948161075
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyseerr/package.nix b/pkgs/by-name/je/jellyseerr/package.nix
> @@ -54,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postBuild
>    '';
>  
> +  postBuild = ''
> +    # Clean up broken symlinks left behind by `pnpm prune`
> +    find node_modules -type l ! -exec test -e {} \; -delete

According to the discussion in https://github.com/NixOS/nixpkgs/pull/380354#discussion_r1948148025, this can be simplified to:

```suggestion
    # Clean up broken symlinks left behind by `pnpm prune`
    # https://github.com/pnpm/pnpm/issues/3645
    find node_modules -xtype l -delete
```

So `xtype` will already do the check for you.
