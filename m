From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: cudaPackages.hasCudaObjects: init
Date: Fri, 01 Nov 2024 14:46:20 +0000
Message-ID: <351679.rc1825907077@nixpkgs.nixlore.dev>
In-Reply-To: <351679.rc1824293298@nixpkgs.nixlore.dev>
References: <351679@nixpkgs.nixlore.dev> <351679.rc1824293298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351679#discussion_r1825907077
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/has-cuda-objects.nix b/pkgs/development/cuda-modules/has-cuda-objects.nix
> @@ -0,0 +1,105 @@
> [...]
> +          # we run cuobjdump again since --list-ptx interferes with requiredCapabilities
> +          if cuobjdump --list-ptx "$fname" 1>/dev/null 2>/dev/null; then
> +            echo "  Has PTX"
> +          else
> +            echo "  Does NOT have PTX"
> +            all_requirements_found=false
> +          fi
> +        ''}

Yes. Currently the test in its current form only checks the exit code of cuobjdump, but for librealsense it prints:

```
PTX file    1: librealsense2.so.2.56.1.sm_52.ptx
PTX file    2: librealsense2.so.2.56.2.sm_52.ptx
PTX file    3: librealsense2.so.2.56.3.sm_52.ptx
```

which targets sm_52, and thus I assume it is not runtime compiled?
