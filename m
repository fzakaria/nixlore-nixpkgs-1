From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: cudaPackages.hasCudaObjects: init
Date: Thu, 31 Oct 2024 11:25:41 +0000
Message-ID: <351679.rc1824293298@nixpkgs.nixlore.dev>
In-Reply-To: <351679.patch.4b26f47faa8e@nixpkgs.nixlore.dev>
References: <351679@nixpkgs.nixlore.dev> <351679.patch.4b26f47faa8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351679#discussion_r1824293298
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

how can i test for runtime compiled PTX objects? Are there any examples in nixpkgs you can think of?
