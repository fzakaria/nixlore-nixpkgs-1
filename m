From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoarder: rename to karakeep, nixos/karakeep: init module
Date: Sun, 20 Apr 2025 14:47:13 +0000
Message-ID: <399603.rc2051740004@nixpkgs.nixlore.dev>
In-Reply-To: <399603.patch.9790df596840@nixpkgs.nixlore.dev>
References: <399603@nixpkgs.nixlore.dev> <399603.patch.9790df596840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399603#discussion_r2051740004
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
> @@ -0,0 +1,228 @@
> [...]
> +            DISABLE_SIGNUPS = "true";
> +            DISABLE_NEW_RELEASE_CHECK = "true";
> +          }
> +        '';
> +      };
> +
> +      extraShell = lib.mkOption {
> +        description = ''

This offers a lot of flexibility, but it seems more idiomatic to expose an EnvironmentFile in systemd services for dealing with secrets.
