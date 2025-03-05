From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:58:52 +0000
Message-ID: <367695.rc1981461459@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981461459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
> @@ -6,72 +6,105 @@
> [...]
>    ];
> 
>    postPatch = ''
> -    patchShebangs image/blit_src/create_hsaco_ascii_file.sh
> -    patchShebangs core/runtime/trap_handler/create_trap_handler_header.sh
> -    patchShebangs core/runtime/blit_shaders/create_blit_shader_header.sh
> +    patchShebangs --host image
> +    patchShebangs --host core

nit: could be combined into one
