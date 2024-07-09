From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 15:46:02 +0000
Message-ID: <325791.rc1670765504@nixpkgs.nixlore.dev>
In-Reply-To: <325791.rc1670587078@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.rc1670587078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670765504
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -3,12 +3,19 @@ let
> [...]
>        nvidia_x11 = config.hardware.nvidia.package;
>      };
>    };
> +  unstableOverrides = {
> +    inherit (cfg) acceleration;
> +  };
> +
> +  ollamaPackage = cfg.package.override (previousPackageArgs:

Yeah it wasn't the name, maybe I just misread something. As for the "20' reading" comment, that was to convince myself that `override` will indeed pass an attrset with the same names as the autocalled function's arguments... it didn't occur to me to read the docs instead
