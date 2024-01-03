From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 03 Jan 2024 13:10:10 +0000
Message-ID: <278454.rc1440436212@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1440436212
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,108 @@
> [...]
> +        "network-online.target"
> +      ];
> +      wantedBy = [
> +        "multi-user.target"
> +      ];
> +
> +      environment = {
> +        PYTHONPATH = "${pkg.pythonPath}:${pkg}/lib/${pkg.python.libPrefix}/site-packages";

Rather than set `PYTHONPATH`, I'd recommend you take a look at `tandoor-recipes` and `paperperless`'s way of invoking `gunicorn`.

This feels more brittle in comparison.

Let me know if you need more direction.
