From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: Fix upstream issue with shared memory backing file creation
Date: Sun, 02 Feb 2025 19:31:08 +0000
Message-ID: <378844.rc1938561122@nixpkgs.nixlore.dev>
In-Reply-To: <378844.rc1938524423@nixpkgs.nixlore.dev>
References: <378844@nixpkgs.nixlore.dev> <378844.rc1938524423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378844#discussion_r1938561122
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

I am not opposed to add the patch here. Pulling in upstream patches via `fetchpatch` ahead of release is common to fix severe, or at least annoying problems. 
I think the question was more aiming at what urgency we should apply to pull in upstream patches and if the waiting time for the next release may be short anyway.
