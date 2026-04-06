From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Mon, 06 Apr 2026 17:06:55 +0000
Message-ID: <421944.rc3040616230@nixpkgs.nixlore.dev>
In-Reply-To: <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r3040616230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden-litestream.nix b/nixos/tests/vaultwarden-litestream.nix
> @@ -0,0 +1,130 @@
> [...]
> +            serviceConfig = {
> +              RuntimeDirectory = "litestream";
> +              ExecStartPre = "+/bin/sh -c 'chmod 660 ${dbPath}; chmod 770 /var/lib/vaultwarden'";
> +            };
> +          };
> +        };
> +
> +        tmpfiles.rules = [

Please use tmpfiles.settings
