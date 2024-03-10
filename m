From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Sun, 10 Mar 2024 13:03:57 +0000
Message-ID: <291305.rc1518845927@nixpkgs.nixlore.dev>
In-Reply-To: <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1518845927
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
> @@ -0,0 +1,96 @@
> [...]
> +    "-DMSM_SUPPORT=${onOff msm}"
> +    "-DPANFROST_SUPPORT=${onOff panfrost}"
> +    "-DPANTHOR_SUPPORT=${onOff panthor}"
> +    "-DASCEND_SUPPORT=${onOff ascend}"
> +  ] ++ optional nvidia "-DNVML_INCLUDE_DIRS=${cudatoolkit}/include"
> +  ++ optional nvidia "-DNVML_LIBRARIES=${cudatoolkit}/targets/x86_64-linux/lib/stubs/libnvidia-ml.so"
> +  ;
> +

```suggestion
  ] ++ lib.optionals nvidia [
    "-DNVML_INCLUDE_DIRS=${cudatoolkit}/include"
    "-DNVML_LIBRARIES=${cudatoolkit}/targets/x86_64-linux/lib/stubs/libnvidia-ml.so"
  ];
```

I think we can use lib.optionals here :)
And remove `with lib;` (I forgot to do that last time).
