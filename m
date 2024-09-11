From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Wed, 11 Sep 2024 14:30:28 +0000
Message-ID: <339874.rc1754756917@nixpkgs.nixlore.dev>
In-Reply-To: <339874.rc1753881892@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.rc1753881892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1754756917
X-GitHub-Login: 4evy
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

In `programs.gpu-screen-recorder.enable`?

Smth: `To avoid a bug that breaks gpu screen recorder on suspend set powerManagement.enable to true`
