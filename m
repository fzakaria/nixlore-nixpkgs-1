From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 0.8.7-beta; nixos/ersatztv init module
Date: Sun, 28 Jul 2024 20:52:25 +0000
Message-ID: <330706.rc1694322938@nixpkgs.nixlore.dev>
In-Reply-To: <330706.patch.cad57c2f18f1@nixpkgs.nixlore.dev>
References: <330706@nixpkgs.nixlore.dev> <330706.patch.cad57c2f18f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330706#discussion_r1694322938
X-GitHub-Login: ibizaman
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

Would you be able to add an option to override the port?

I _think_ that would require editing the `appsettings.json` file so not sure how practical that would be. https://github.com/ErsatzTV/ErsatzTV/blob/c0b5ecd388d60c354e8019e204a0093060edb39c/ErsatzTV/appsettings.json#L31
