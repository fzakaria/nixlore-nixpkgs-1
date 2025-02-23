From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add PAM support to SLURM
Date: Sun, 23 Feb 2025 21:23:41 +0000
Message-ID: <384285.rc1966892800@nixpkgs.nixlore.dev>
In-Reply-To: <384285.rc1966769921@nixpkgs.nixlore.dev>
References: <384285@nixpkgs.nixlore.dev> <384285.rc1966769921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384285#discussion_r1966892800
X-GitHub-Login: markuskowa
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

We can not assume that `/build` is a stable directory. (1) This directory is configurable via `sandbox-build-dir`. (2) The build fails when the sandbox is turned off via `sandbox false`. (3) It makes debugging build via nix-shell impossible, since it now tries to create `/build/_out/...` in the `preConfigure` phase.
Is there a way to add a patch that allows for a more stable solution?
