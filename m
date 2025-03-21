From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Fri, 21 Mar 2025 12:16:12 +0000
Message-ID: <390602.rc2007466667@nixpkgs.nixlore.dev>
In-Reply-To: <390602.patch.c486c6f553d6@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev> <390602.patch.c486c6f553d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#discussion_r2007466667
X-GitHub-Login: amarshall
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

Only the first two patches need to be conditioned, the remaining work okay on e.g. Darwin.
