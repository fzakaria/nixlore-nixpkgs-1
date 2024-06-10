From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: minor cleanups
Date: Mon, 10 Jun 2024 21:26:39 +0000
Message-ID: <317188.rc1633846971@nixpkgs.nixlore.dev>
In-Reply-To: <317188.patch.e40abba1ed43@nixpkgs.nixlore.dev>
References: <317188@nixpkgs.nixlore.dev> <317188.patch.e40abba1ed43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317188#discussion_r1633846971
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -275,7 +275,7 @@ in
>                softdep nvidia post: nvidia-uvm
>              '';
>            };
> -          systemd.tmpfiles.rules = lib.optional config.virtualisation.docker.enableNvidia "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin";
> +          systemd.tmpfiles.rules = lib.mkIf config.virtualisation.docker.enableNvidia "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin";

Correct me if I'm wrong, but I think `lib.optional` wraps its result in a list (or returns an empty list) whereas `lib.mkIf` wraps its result in a magic module system function thing that _assigns_ its result as-is (or does nothing). `systemd.tmpfiles.rules` requires a list, so this causes an error when `virtualisation.docker.enableNvidia = true`.

```suggestion
          systemd.tmpfiles.rules = lib.mkIf config.virtualisation.docker.enableNvidia [ "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin" ];
```
