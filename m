From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: assert `open` option is manually set on drivers >= 560
Date: Fri, 13 Sep 2024 14:17:38 +0000
Message-ID: <339025.rc1758957933@nixpkgs.nixlore.dev>
In-Reply-To: <339025.patch.43764ae2c337@nixpkgs.nixlore.dev>
References: <339025@nixpkgs.nixlore.dev> <339025.patch.43764ae2c337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339025#discussion_r1758957933
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -319,8 +326,7 @@ in
>            };
>            environment.systemPackages = [ nvidia_x11.bin ];
>  
> -          hardware.nvidia.open = lib.mkIf (lib.versionOlder nvidia_x11.version "560") (lib.mkDefault false);
> -          hardware.nvidia.gsp.enable = lib.mkDefault (cfg.open || lib.versionAtLeast nvidia_x11.version "555");
> +          hardware.nvidia.gsp.enable = lib.mkDefault (useOpenModules || lib.versionAtLeast nvidia_x11.version "555");

Make this the default attribute like with other option.
Don't forget to add `== true` to the defaultText.
