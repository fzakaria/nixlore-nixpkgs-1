From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbrf: fix build
Date: Thu, 09 Nov 2023 19:37:13 +0000
Message-ID: <266190.rc1388500934@nixpkgs.nixlore.dev>
In-Reply-To: <266190.rc1388460023@nixpkgs.nixlore.dev>
References: <266190@nixpkgs.nixlore.dev> <266190.rc1388460023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266190#discussion_r1388500934
X-GitHub-Login: ghost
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

an issue or a PR? the [repo](https://github.com/cfcohen/openbrf) appears dead, last commit is from 2016 with no outstanding PRs and the only [issue](https://github.com/cfcohen/openbrf/issues) looks like spam for pokerai in 2019.

I could also just use the older version of the library. eg:

```nix
let
  vcg-1_0_1 = vcg.overrideAttrs(final: prev: {
    version = "1.0.1";
    src = fetchFromGitHub {
      owner = "cnr-isti-vclab";
      repo = "vcglib";
      rev = "v${final.version}";
      hash = "sha256-Tvxe88izIxnIZNpTmgfTUExHTsED4JExiiwfmxGTCEo=";
    };
  });
in
mkDerivation {
```

which doesn't need a patch. perhaps that is better. idk.
