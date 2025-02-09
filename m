From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: fix noBrokenSymlinks
Date: Sun, 09 Feb 2025 16:43:43 +0000
Message-ID: <380532.rc1948146932@nixpkgs.nixlore.dev>
In-Reply-To: <380532.patch.234ad6c85400@nixpkgs.nixlore.dev>
References: <380532@nixpkgs.nixlore.dev> <380532.patch.234ad6c85400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380532#discussion_r1948146932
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

```suggestion
    # Clean up broken symlinks left behind by `pnpm prune`
    # https://github.com/pnpm/pnpm/issues/3645
    find node_modules -type l ! -exec test -e {} \; -delete
```
