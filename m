From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Sun, 28 Apr 2024 17:57:53 +0000
Message-ID: <262892.rc1582261789@nixpkgs.nixlore.dev>
In-Reply-To: <262892.rc1485568036@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.rc1485568036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1582261789
X-GitHub-Login: ambroisie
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

> Does anything actually create the tandoor_recipes user?

Systemd does, when the service is running.

I have recently [uploaded a change](#298168) (inspired by Photoprism's module) to attach to the service's namespace to make this work reliably. Something like `sudo /var/lib/tandoor-recipes/tandoor-recipes-manage` should work (you need the `sudo` to be able to read/execute the file IIRC).
