From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Wed, 13 Mar 2024 04:38:55 +0000
Message-ID: <291305.rc1522501526@nixpkgs.nixlore.dev>
In-Reply-To: <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1522501526
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
> @@ -0,0 +1,97 @@
> [...]
> +    "-DAPPLE_SUPPORT=${onOff apple}"
> +    "-DMSM_SUPPORT=${onOff msm}"
> +    "-DPANFROST_SUPPORT=${onOff panfrost}"
> +    "-DPANTHOR_SUPPORT=${onOff panthor}"
> +    "-DASCEND_SUPPORT=${onOff ascend}"
> +  ] ++ lib.optionals nvidia [
> +    "-DNVML_INCLUDE_DIRS=${cudatoolkit}/include"
> +    "-DNVML_LIBRARIES=${cudatoolkit}/targets/x86_64-linux/lib/stubs/libnvidia-ml.so"

i think this doesn't do anything after https://github.com/Syllo/nvtop/commit/8b6519eebc566b496e5d3a04ab0dc0c561f458dd
