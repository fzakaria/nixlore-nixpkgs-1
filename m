From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 14:00:50 +0000
Message-ID: <325791.rc1670587078@nixpkgs.nixlore.dev>
In-Reply-To: <325791.patch.f95457b3e891@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.patch.f95457b3e891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670587078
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

`prev` really was ok though
