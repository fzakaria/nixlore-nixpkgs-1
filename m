From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Mon, 18 Mar 2024 18:54:40 +0000
Message-ID: <291305.rc1529086820@nixpkgs.nixlore.dev>
In-Reply-To: <291305.rc1522573437@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.rc1522573437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1529086820
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
> @@ -0,0 +1,97 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ cmake gtest ] ++ lib.optional nvidia addOpenGLRunpath;
> +
> +  buildInputs = with lib; [ ncurses udev ]
> +    ++ optional nvidia cudatoolkit
> +    ++ optional needDrm libdrm
> +  ;

No need to manually point out how to format things. Once the RFC is implemented, CI will do that, and until then it doesn't really matter how it's formatted imo, as long as it's readable :)
