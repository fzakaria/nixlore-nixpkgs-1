From: "coonce" <coonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: fix noBrokenSymlinks
Date: Wed, 12 Feb 2025 13:32:54 +0000
Message-ID: <380532.rc1952655613@nixpkgs.nixlore.dev>
In-Reply-To: <380532.rc1952344267@nixpkgs.nixlore.dev>
References: <380532@nixpkgs.nixlore.dev> <380532.rc1952344267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380532#discussion_r1952655613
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
> +    pnpm store prune

Darn, I should have tested this a bit more. Now I can't get the error to occur at all, so I'm not sure how to troubleshoot this, but I'll take another look.
