From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Thu, 15 May 2025 08:43:49 +0000
Message-ID: <403645.rc2090626333@nixpkgs.nixlore.dev>
In-Reply-To: <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2090626333
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -872,11 +840,74 @@ in
> [...]
> +              SELECT pg_is_in_recovery() \gset
> +              \if :pg_is_in_recovery
> +              \i still-recovering
> +              \endif
> +            EOF
> +          }
> +          while ! check-connection 2> /dev/null; do
> +              if ! systemctl is-active --quiet postgresql.service; then exit 1; fi

The `systemctl is-active` call sometimes fails with `Failed to retrieve unit state: Transport endpoint is not connected` - couldn't reproduce it reliably, yet.
