From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Tue, 23 Jul 2024 20:07:24 +0000
Message-ID: <329450.rc1688650985@nixpkgs.nixlore.dev>
In-Reply-To: <329450.patch.bfeb6e74cf4d@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev> <329450.patch.bfeb6e74cf4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#discussion_r1688650985
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -302,6 +302,8 @@ in
>              extraPackages32 = [ nvidia_x11.lib32 ];
>            };
>            environment.systemPackages = [ nvidia_x11.bin ];
> +
> +          hardware.nvidia.open = lib.mkIf (lib.versionAtLeast nvidia_x11.version "560") (lib.mkDefault true);

```suggestion
          hardware.nvidia.open = lib.mkDefault (lib.versionAtLeast nvidia_x11.version "560");
```
