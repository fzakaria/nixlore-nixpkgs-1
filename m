From: "allout58" <allout58@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 17 Nov 2025 14:54:27 +0000
Message-ID: <348655.rc2534409774@nixpkgs.nixlore.dev>
In-Reply-To: <348655.rc2533499476@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.rc2533499476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2534409774
X-GitHub-Login: allout58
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

Here's a listing of the "config" directory on my current install
https://github.com/user-attachments/assets/1a150179-5ec4-44e5-9f57-c381f5c324ff

So yeah, not a ton of stuff. I'll try DynamicUser and see how that goes
