From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: fix noBrokenSymlinks
Date: Thu, 13 Feb 2025 09:17:24 +0000
Message-ID: <380532.rc1954120466@nixpkgs.nixlore.dev>
In-Reply-To: <380532.rc1952344267@nixpkgs.nixlore.dev>
References: <380532@nixpkgs.nixlore.dev> <380532.rc1952344267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380532#discussion_r1954120466
X-GitHub-Login: pta2002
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
> +    pnpm store prune

Maybe it's best to take the approach of e.g. https://github.com/NixOS/nixpkgs/pull/378937 and disable the warning, if it all seems to work? If not, the first approach with find seems like it should probably be work
