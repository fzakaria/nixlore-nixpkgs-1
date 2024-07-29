From: "allout58" <allout58@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 0.8.7-beta; nixos/ersatztv init module
Date: Mon, 29 Jul 2024 02:16:18 +0000
Message-ID: <330706.rc1694428815@nixpkgs.nixlore.dev>
In-Reply-To: <330706.rc1694322938@nixpkgs.nixlore.dev>
References: <330706@nixpkgs.nixlore.dev> <330706.rc1694322938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330706#discussion_r1694428815
X-GitHub-Login: allout58
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,126 @@
> [...]
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.group == "ersatztv") { ersatztv = { }; };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      # from https://ersatztv.org/docs/user-guide/install#manual-installation-2
> +      allowedTCPPorts = [ 8409 ];

Oh actually, it might not matter, it looks like it only looks for the config file in the same directory as the executable, I'm not sure that's possible with the way I understand NixOS to work...
