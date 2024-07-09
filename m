From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 10:06:00 +0000
Message-ID: <325791.rc1670190127@nixpkgs.nixlore.dev>
In-Reply-To: <325791.rc1670129370@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.rc1670129370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670190127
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

As far as I can tell this wouldn't work at all because the problem comes from using the unstable package in the stable module, which "expects" the stable package that does still use `linuxPackages`. The `linuxPackages` override is useful for the stable package, but breaks the unstable package. Therefore, whether to include `linuxPackages` in the override needs to be dynamic based on whether the package used is stable or unstable, or more specifically whether it does or does not have `linuxPackages` as an input.
