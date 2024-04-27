From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Sat, 27 Apr 2024 23:58:32 +0000
Message-ID: <262892.rc1581975305@nixpkgs.nixlore.dev>
In-Reply-To: <262892.rc1485568036@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.rc1485568036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1581975305
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tandoor-recipes-script-name.nix b/nixos/tests/tandoor-recipes-script-name.nix
> @@ -0,0 +1,40 @@
> [...]
> +    # Wait for the service to respond
> +    machine.wait_for_unit("tandoor-recipes.service")
> +    machine.wait_until_succeeds(f"{curl} {login_url}")
> +
> +    # Get CSRF token for later requests
> +    csrf_token = machine.succeed(f"grep csrftoken {cookie_jar_path} | cut --fields=7")
> +
> +    machine.succeed(f"DJANGO_SUPERUSER_PASSWORD='{password}' ${pkgs.tandoor-recipes}/lib/tandoor-recipes/manage.py createsuperuser --no-input --username='{username}' --email=nobody@example.com")

And `machine.succeed("/var/lib/tandoor-recipes/tandoor-recipes-manage migrate")` says "django.db.utils.OperationalError: unable to open database file".
