From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: assert `open` option is manually set on drivers >= 560
Date: Mon, 16 Sep 2024 09:31:41 +0000
Message-ID: <339025.rc1760819201@nixpkgs.nixlore.dev>
In-Reply-To: <339025.patch.43764ae2c337@nixpkgs.nixlore.dev>
References: <339025@nixpkgs.nixlore.dev> <339025.patch.43764ae2c337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339025#discussion_r1760819201
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -257,15 +259,17 @@ in
> [...]
>        };
>  
>        gsp.enable = lib.mkEnableOption ''
>          the GPU System Processor (GSP) on the video card
>        '' // {
> +        default = useOpenModules || lib.versionAtLeast nvidia_x11.version "555";
>          defaultText = lib.literalExpression ''
>            config.hardware.nvidia.open || lib.versionAtLeast config.hardware.nvidia.package.version "555"

```suggestion
          config.hardware.nvidia.open == true || lib.versionAtLeast config.hardware.nvidia.package.version "555"
```
