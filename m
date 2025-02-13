From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: fix noBrokenSymlinks
Date: Thu, 13 Feb 2025 18:23:55 +0000
Message-ID: <380532.rc1955020263@nixpkgs.nixlore.dev>
In-Reply-To: <380532.patch.234ad6c85400@nixpkgs.nixlore.dev>
References: <380532@nixpkgs.nixlore.dev> <380532.patch.234ad6c85400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380532#discussion_r1955020263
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
> +    find node_modules -xtype l -delete
> +  '';

So I tested a bit, running pnpm commands manually. Those symlinks are 100% left behind by pnpm prune, agreed.

Since we're running pnpm prune manually above, I think we should move this command right after that, and not in a postBuild hook.

Btw we're now back to where we started with this PR and I still think it makes sense to mention the upstream issue in the comment here (see https://github.com/NixOS/nixpkgs/pull/380532#discussion_r1948146932). This way, you can look it up later and if that issue is closed, you can potentially remove the manual deletion here. Nobody is going to do that... without a link.
