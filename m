From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vapoursynth-{bm3d,bm3dcuda,bm3dcpu,bm3dhip,dfttest,hqdn3d,knlmeanscl,wnnm},vs-{dfttest2,dfttest2cuda,dfttest2gcc,dfttest2hip,nlm-cuda,nlm-ispc},neo_{dfttest,f3kdb}: init
Date: Fri, 09 Aug 2024 12:29:36 +0000
Message-ID: <333321.rc1711376663@nixpkgs.nixlore.dev>
In-Reply-To: <333321.patch.48328a7a34fa@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev> <333321.patch.48328a7a34fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321#discussion_r1711376663
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-wnnm/package.nix b/pkgs/by-name/va/vapoursynth-wnnm/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  cmake,
> +  pkg-config,
> +  mkl,
> +  vapoursynth,
> +  zimg,
> +}:
> +
> +gcc12Stdenv.mkDerivation (finalAttrs: {

Why the restriction to GCC 12? I understand that GCC 13 may produce incorrect code with CUDA, but this specific package does not rely on it.
