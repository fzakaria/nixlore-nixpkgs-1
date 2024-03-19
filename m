From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Tue, 19 Mar 2024 10:53:23 +0000
Message-ID: <291305.rc1530138159@nixpkgs.nixlore.dev>
In-Reply-To: <291305.rc1522501526@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.rc1522501526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1530138159
X-GitHub-Login: gbtb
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

Nice catch. I deleted this part and full package builds fine. Though I can't confirm that nvidia reporting actually work because I don't have nvidia GPU
