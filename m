From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Wed, 16 Jul 2025 19:00:47 +0000
Message-ID: <421088.rc2211315779@nixpkgs.nixlore.dev>
In-Reply-To: <421088.rc2210910747@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev> <421088.rc2210910747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#discussion_r2211315779
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -129,137 +128,191 @@
> [...]
> -        assertion =
> -          ((builtins.length config.hardware.nvidia-container-toolkit.csv-files) > 0)
> -          -> config.hardware.nvidia-container-toolkit.discovery-mode == "csv";
> -        message = ''When CSV files are provided, `config.hardware.nvidia-container-toolkit.discovery-mode` has to be set to `csv`.'';
> -      }
> -    ];
> +  config = lib.mkMerge [
> +    (lib.mkIf config.virtualisation.docker.enableNvidia {

It is. But people still follow tutorials that point to the old way. This is just a way to be nicer to them in NixOS. I hope we can eventually remove this and settle on CDI for good at some point.
