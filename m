From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: Fix upstream issue with shared memory backing file creation
Date: Sun, 02 Feb 2025 16:02:32 +0000
Message-ID: <378844.rc1938524423@nixpkgs.nixlore.dev>
In-Reply-To: <378844.patch.639263e26048@nixpkgs.nixlore.dev>
References: <378844@nixpkgs.nixlore.dev> <378844.patch.639263e26048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378844#discussion_r1938524423
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-vUGD/LxDR3wlR5m0Kd8abldsBC50otL4s31Tey/5gVc=";
>    };
>  
> +  patches = [ ./open-mpi_issue12784.patch ];

If I see this correctly, this is essentially a just copy of https://github.com/open-mpi/ompi/pull/13003/files?
In this case please use `fetchpatch` to pull in the patch directly from the openmpi PR. Also add a comment that this patch can be removed with next update and name the patch something like "single-session-dirs" (the origin will clear from the URL).
