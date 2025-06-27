From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Fri, 27 Jun 2025 15:47:04 +0000
Message-ID: <403645.rc2172318775@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2090626333@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2090626333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2172318775
X-GitHub-Login: Ma27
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

My personal stance on this is far simpler: the code-path doesn't need certain privileges, so it shouldn't have those. So my approach would've been to just re-use the postgresql.service hardening and call it a day.

Anyways, this is not critical and can be done in a follow-up. So, I'll close this now.
