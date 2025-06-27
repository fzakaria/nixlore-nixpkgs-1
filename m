From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Fri, 27 Jun 2025 15:53:21 +0000
Message-ID: <403645.rc2172329155@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2090626333@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2090626333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2172329155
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

> just re-use the postgresql.service hardening

Well, that's the problem. That isn't as straight-forward. Because this part is configurable. So I can't just move it out to a common section and include it in both - because then some configuration which is only required for the server would affect this. For example, we'd really not need to set `MemoryDenyWriteExecutable` or `SystemCallFilter` to the same as the server does, here. So now, I need to write, at least in parts, two distinct sets of hardening flags. But now.. I need to actually think about it. Which parts do I need, which do I not need?

The answer, with the limited knowledge I have, so far, would be to "give it `DynamicUser`, which has a lot of nice defaults and call it a day". But that's precisely the thing that doesn't work here :/

It's not that I don't want to do it - it's that I'm turning in circles.
