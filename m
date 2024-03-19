From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Tue, 19 Mar 2024 10:56:24 +0000
Message-ID: <291305.rc1530142269@nixpkgs.nixlore.dev>
In-Reply-To: <291305.rc1522573437@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.rc1522573437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1530142269
X-GitHub-Login: gbtb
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

I'm using nixpkgs-fmt for formatting, IMO the file is readable enough. Let's wait for official formatting validation and then fix any discrepancies that will be found.
