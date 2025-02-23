From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add PAM support to SLURM
Date: Sun, 23 Feb 2025 23:05:42 +0000
Message-ID: <384285.rc1966922880@nixpkgs.nixlore.dev>
In-Reply-To: <384285.rc1966769921@nixpkgs.nixlore.dev>
References: <384285@nixpkgs.nixlore.dev> <384285.rc1966769921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384285#discussion_r1966922880
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
> @@ -144,16 +145,34 @@ stdenv.mkDerivation rec {
>      ]
>      ++ (lib.optional enableGtk2 "--disable-gtktest")
>      ++ (lib.optional (!enableX11) "--disable-x11")
> -    ++ (lib.optional (enableNVML) "--with-nvml");
> +    ++ (lib.optional enableNVML "--with-nvml")
> +    ++ (lib.optional enablePAM "--enable-pam --with-pam_dir=/build/_out/lib/security");

Right, I didn't realize how this relied on the sandbox, since I never turn it off, nor change location
