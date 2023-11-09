From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbrf: fix build
Date: Thu, 09 Nov 2023 19:56:13 +0000
Message-ID: <266190.rc1388519230@nixpkgs.nixlore.dev>
In-Reply-To: <266190.rc1388460023@nixpkgs.nixlore.dev>
References: <266190@nixpkgs.nixlore.dev> <266190.rc1388460023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266190#discussion_r1388519230
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openbrf/default.nix b/pkgs/applications/misc/openbrf/default.nix
> @@ -12,12 +12,22 @@ mkDerivation {
> [...]
>  
> -  buildInputs = [ qtbase vcg glew ];
> +  patches = [
> +    # split BoundaryWeight into BoundaryQuadricWeight and QualityQuadricWeight
> +    # while preserving the original values where used.
> +    # old: https://github.com/cnr-isti-vclab/vcglib/blob/a8e87662b63ee9f4ded5d4699b28d74183040803/vcg/complex/algorithms/local_optimization/tri_edge_collapse_quadric.h#L491
> +    # new: https://github.com/cnr-isti-vclab/vcglib/blob/e4950d12e2db7f6ec3e587b06b2a0474b4f08d96/vcg/complex/algorithms/local_optimization/tri_edge_collapse_quadric.h#L590
> +    ./vcgmesh.diff

It's not archived, so they may respond warmly to a PR. Niche tools like these generally don't receive updates unless there are breakages, and package distributions like nixpkgs is where such breakages are commonly discovered.

Skimming the fix, i understand this is an outdated vendored library?
