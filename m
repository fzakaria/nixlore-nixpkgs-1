From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 10:24:25 +0000
Message-ID: <325791.rc1670224601@nixpkgs.nixlore.dev>
In-Reply-To: <325791.rc1670129370@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.rc1670129370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670224601
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -3,12 +3,19 @@ let
> [...]
>      inherit (cfg) acceleration;
>      linuxPackages = config.boot.kernelPackages // {
>        nvidia_x11 = config.hardware.nvidia.package;
>      };
>    };
> +  unstableOverrides = {
> +    inherit (cfg) acceleration;
> +  };

You did catch that this tests passthru args, which is not intended. I meant to test the function inputs when the package function is called by `pkgs.callPackage`.

Do you remember the name of the function inputs attrset? I seem to remember something like `package.drvAttrs`, but I can't remember well, and I'm having trouble finding documentation about it online.
