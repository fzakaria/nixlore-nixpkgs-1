From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Thu, 12 Jun 2025 17:16:56 +0000
Message-ID: <403645.rc2143259335@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2090626333@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2090626333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2143259335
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

I mean, I can randomly apply those hardening settings, but it feels odd. There is no user provided code running in those `psql` calls, so I don't know what to harden against. Thus I can't make my mind up about which settings to actually add there.

(that's based on my understanding of why PostgreSQL as a *service* is hardenend - it takes connections from users and does stuff with their input etc. - but this ain't no service!)
