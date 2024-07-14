From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/obs-studio: optionally enable v4l2loopback
Date: Sun, 14 Jul 2024 17:43:06 +0000
Message-ID: <312112.rc1677176726@nixpkgs.nixlore.dev>
In-Reply-To: <312112.patch.58965afbe3d5@nixpkgs.nixlore.dev>
References: <312112@nixpkgs.nixlore.dev> <312112.patch.58965afbe3d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312112#discussion_r1677176726
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/obs-studio.nix b/nixos/modules/programs/obs-studio.nix
> @@ -0,0 +1,37 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    boot = mkIf cfg.enableVirtualCamera {

I think `kernelModules = [ "v4l2loopback" ];` is also necessary? At least from my testing.
