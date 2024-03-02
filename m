From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Sat, 02 Mar 2024 21:49:38 +0000
Message-ID: <292873.rc1510081939@nixpkgs.nixlore.dev>
In-Reply-To: <292873.patch.d9188fc882a4@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.patch.d9188fc882a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1510081939
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +          A model can be manually downloaded leaving this option false with a
> +          command like the following
> +
> +          > TABBY_ROOT=/var/lib/tabby tabby download --model TabbyML/StarCoder-1B
> +        '';
> +      };
> +      acceleration = lib.mkOption {

Would you mind if we took the defaults from config.supportCuda and supportRocm. I dont think we need to have this manually configurable. If the user has cuda enabled use cuda should be the easy default.
