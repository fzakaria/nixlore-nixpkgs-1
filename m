From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/obs-studio: optionally enable v4l2loopback
Date: Sat, 21 Sep 2024 19:46:06 +0000
Message-ID: <312112.rc1769644738@nixpkgs.nixlore.dev>
In-Reply-To: <312112.rc1677176726@nixpkgs.nixlore.dev>
References: <312112@nixpkgs.nixlore.dev> <312112.rc1677176726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312112#discussion_r1769644738
X-GitHub-Login: CaptainJawZ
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

you're right! gonna add it
