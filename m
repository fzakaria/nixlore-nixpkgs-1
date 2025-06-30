From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Mon, 30 Jun 2025 17:51:26 +0000
Message-ID: <411635.rc2175603260@nixpkgs.nixlore.dev>
In-Reply-To: <411635.patch.11d8fbb0b62f@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.patch.11d8fbb0b62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2175603260
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sharkey.nix b/nixos/modules/services/web-apps/sharkey.nix
> @@ -0,0 +1,300 @@
> [...]
> +          host = "/run/postgresql";
> +          db = "sharkey";
> +        };
> +
> +        systemd.services.sharkey = {
> +          after = [ "postgresql.service" ];
> +          bindsTo = [ "postgresql.service" ];
> +        };

After #403645, this should now probably be `postgresql.target`.
