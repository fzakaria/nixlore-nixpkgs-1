From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:44:17 +0000
Message-ID: <367695.rc1981429123@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981429123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix b/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rocm-merged-llvm
> +  ];
> +  checkPhase = ''
> +    if [ ! -d "$out/${python.sitePackages}/ck4inductor" ]; then
> +      echo "ck4inductor isn't at the expected location in $out/${python.sitePackages}/ck4inductor"
> +      exit 1
> +    fi
> +  '';

```suggestion
  pname = "ck4inductor";
  version = "6.4.0";
  pyproject = true;

  inherit (composable_kernel) src;

  build-system = [
    setuptools
    setuptools-scm
  ];

  propagatedBuildInputs = [
    # At runtime will fail to compile anything with ck4inductor without this
    # can't easily use in checks phase because most of the compiler machinery is in torch
    rocm-merged-llvm
  ];

  pythonImportsCheck = [
    "ck4inductor"
    "ck4inductor.universal_gemm.gen_instances"
    "ck4inductor.universal_gemm.gen_instances"
    "ck4inductor.universal_gemm.op"
  ];

  checkPhase = ''
    if [ ! -d "$out/${python.sitePackages}/ck4inductor" ]; then
      echo "ck4inductor isn't at the expected location in $out/${python.sitePackages}/ck4inductor"
      exit 1
    fi
  '';
```
Can we patch the rocm-merged-llvm into the python code instead ?
