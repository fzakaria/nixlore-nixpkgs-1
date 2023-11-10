From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbrf: fix build
Date: Fri, 10 Nov 2023 21:47:27 +0000
Message-ID: <266721.rc1389954498@nixpkgs.nixlore.dev>
In-Reply-To: <266721.patch.a8f9b0b240a2@nixpkgs.nixlore.dev>
References: <266721@nixpkgs.nixlore.dev> <266721.patch.a8f9b0b240a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266721#discussion_r1389954498
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openbrf/default.nix b/pkgs/applications/misc/openbrf/default.nix
> @@ -12,12 +12,22 @@ mkDerivation {
> [...]
> -  buildInputs = [ qtbase vcg glew ];
> +  patches = [
> +    # split BoundaryWeight into BoundaryQuadricWeight and QualityQuadricWeight
> +    # while preserving the original values where used.
> +    # old: https://github.com/cnr-isti-vclab/vcglib/blob/a8e87662b63ee9f4ded5d4699b28d74183040803/vcg/complex/algorithms/local_optimization/tri_edge_collapse_quadric.h#L491
> +    # new: https://github.com/cnr-isti-vclab/vcglib/blob/e4950d12e2db7f6ec3e587b06b2a0474b4f08d96/vcg/complex/algorithms/local_optimization/tri_edge_collapse_quadric.h#L590
> +    ./vcgmesh.diff
> +  ];

Could you open an issue on the openbrf upstream and refer to it?
