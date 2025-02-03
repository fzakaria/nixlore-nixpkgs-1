From: "mhpierre" <mhpierre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: Fix upstream issue with shared memory backing file creation
Date: Mon, 03 Feb 2025 21:54:43 +0000
Message-ID: <378844.rc1940083057@nixpkgs.nixlore.dev>
In-Reply-To: <378844.rc1938524423@nixpkgs.nixlore.dev>
References: <378844@nixpkgs.nixlore.dev> <378844.rc1938524423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378844#discussion_r1940083057
X-GitHub-Login: mhpierre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-vUGD/LxDR3wlR5m0Kd8abldsBC50otL4s31Tey/5gVc=";
>    };
>  
> +  patches = [ ./open-mpi_issue12784.patch ];

Well, as a first time contributor here, I'm not sure I have a well formed opinion on the best action to take. I think the upstream issue can indeed be pretty annoying, and maybe patching this can help some people. The next upstream release could well be tomorrow but if it is two months from now, which is also likely looking at their past release schedule, maybe it is worth patching until then.
