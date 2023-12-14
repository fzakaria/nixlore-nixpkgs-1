From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.dc_535: 535.129.03
Date: Thu, 14 Dec 2023 17:59:11 +0000
Message-ID: <273876.rc1427077313@nixpkgs.nixlore.dev>
In-Reply-To: <273876.patch.6e4d90f0b035@nixpkgs.nixlore.dev>
References: <273876@nixpkgs.nixlore.dev> <273876.patch.6e4d90f0b035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273876#discussion_r1427077313
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -48,6 +48,7 @@ in {
>            NVSWITCH_FAILURE_MODE=0;
>            ABORT_CUDA_JOBS_ON_FM_EXIT=1;
>            TOPOLOGY_FILE_PATH=nvidia_x11.fabricmanager + "/share/nvidia-fabricmanager/nvidia/nvswitch";
> +          DATABASE_PATH=nvidia_x11.fabricmanager + "/share/nvidia-fabricmanager/nvidia/nvswitch";

Since this is a path, maybe using a format string would be cleaner
```suggestion
          DATABASE_PATH="${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
```
