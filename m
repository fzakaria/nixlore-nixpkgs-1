From: "coonce" <coonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: fix noBrokenSymlinks
Date: Thu, 13 Feb 2025 22:39:11 +0000
Message-ID: <380532.rc1955309841@nixpkgs.nixlore.dev>
In-Reply-To: <380532.rc1955020263@nixpkgs.nixlore.dev>
References: <380532@nixpkgs.nixlore.dev> <380532.rc1955020263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380532#discussion_r1955309841
X-GitHub-Login: coonce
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
> +    find node_modules -xtype l -delete
> +  '';

Yes, better to keep it all together. 

I'm still having trouble getting `nix-build` to rebuild changes, so hopefully all the updates are included and it builds ok. Sorry for all the back-and-forth.
