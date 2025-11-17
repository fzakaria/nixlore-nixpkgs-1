From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 17 Nov 2025 13:45:16 +0000
Message-ID: <348655.rc2534134613@nixpkgs.nixlore.dev>
In-Reply-To: <348655.rc2533499476@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.rc2533499476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2534134613
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,114 @@
> [...]
> +    users.users = mkIf (cfg.user == "ersatztv") {
> +      ersatztv = {
> +        inherit (cfg) group;
> +        isSystemUser = true;
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.group == "ersatztv") { ersatztv = { }; };

My install currently stores 85MB of data, so not too bad. Could be dynamicuser AFAIK.
