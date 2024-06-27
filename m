From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: move TOPOLOGY_FILE_PATH and DATABASE_PATH into nvidia-fabricmanager service definition
Date: Thu, 27 Jun 2024 15:54:48 +0000
Message-ID: <320830.rc1657393679@nixpkgs.nixlore.dev>
In-Reply-To: <320830.patch.70ff2154497c@nixpkgs.nixlore.dev>
References: <320830@nixpkgs.nixlore.dev> <320830.patch.70ff2154497c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320830#discussion_r1657393679
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -46,8 +46,6 @@ in
>            TRUNK_LINK_FAILURE_MODE = 0;
>            NVSWITCH_FAILURE_MODE = 0;
>            ABORT_CUDA_JOBS_ON_FM_EXIT = 1;
> -          TOPOLOGY_FILE_PATH = "${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
> -          DATABASE_PATH = "${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";

Side-note: I find these passthru packages in nvidia_x11 rather annoying; we recently found that e.g. libXNctrl could be moved out of `nvidia_x11` entirely (https://github.com/NixOS/nixpkgs/pull/318092); do you know if is fabricmanager driver-locked?
