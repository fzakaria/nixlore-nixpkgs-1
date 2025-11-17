From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 17 Nov 2025 10:15:26 +0000
Message-ID: <348655.rc2533494524@nixpkgs.nixlore.dev>
In-Reply-To: <348655.patch.5cf1b92c066f@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.patch.5cf1b92c066f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2533494524
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,114 @@
> [...]
> +          mode = "700";
> +          inherit (cfg) user group;
> +        };
> +      };
> +      services.ersatztv = {
> +        description = "ErsatzTV";
> +        after = [ "network-online.target" ];
> +        wants = [ "network-online.target" ];

Meh, IIUC this rarely does what one thinks it does, and merely serves to slow down a system's boot time.
