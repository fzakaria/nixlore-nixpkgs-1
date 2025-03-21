From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Fri, 21 Mar 2025 13:16:11 +0000
Message-ID: <390602.rc2007561372@nixpkgs.nixlore.dev>
In-Reply-To: <390602.rc2007466667@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev> <390602.rc2007466667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#discussion_r2007561372
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-3nEGtr+vSV1oZcfdesbKE4G9EuDYFAXqgefyFnJj2TI=";
>    };
>  
> -  patches = [
> +  patches = lib.optional stdenv.hostPlatform.isLinux [

Understand, I'll add the last two patches.
