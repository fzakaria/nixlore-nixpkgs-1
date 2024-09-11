From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Wed, 11 Sep 2024 09:59:37 +0000
Message-ID: <339874.rc1753881892@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1753881892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -18,6 +24,16 @@ in {
> [...]
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Tell NVIDIA driver to preserve video memory on suspend
> +          This is a workaround for an NVIDIA driver bug that breaks CUDA
> +          (and gpu screen recorder) on suspend
> +        '';
> +      };

I don't think we want this option. People should set powerManagement.enable directly instead which could be advertised in a description.
