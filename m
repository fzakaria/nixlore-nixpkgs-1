From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: fix eval with virtualisation.docker.enableNvidia enabled
Date: Tue, 11 Jun 2024 05:11:19 +0000
Message-ID: <318924.rc1634198743@nixpkgs.nixlore.dev>
In-Reply-To: <318924.patch.319c97cfcb0f@nixpkgs.nixlore.dev>
References: <318924@nixpkgs.nixlore.dev> <318924.patch.319c97cfcb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318924#discussion_r1634198743
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -288,7 +288,7 @@ in
>                softdep nvidia post: nvidia-uvm
>              '';
>            };
> -          systemd.tmpfiles.rules = lib.mkIf config.virtualisation.docker.enableNvidia "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin";
> +          systemd.tmpfiles.rules = lib.mkIf [ config.virtualisation.docker.enableNvidia "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin" ];

```suggestion
          systemd.tmpfiles.rules = lib.mkIf config.virtualisation.docker.enableNvidia [ "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin" ];
```

Don't want to add `[ bool, string ]` to tmpfiles, if that even works.
