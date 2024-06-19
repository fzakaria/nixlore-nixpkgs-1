From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Wed, 19 Jun 2024 01:35:35 +0000
Message-ID: <262892.rc1645280075@nixpkgs.nixlore.dev>
In-Reply-To: <262892.rc1485568036@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.rc1485568036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1645280075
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

> It's a [`nsenter`](https://github.com/NixOS/nixpkgs/blob/e9ee548d90ff586a6471b4ae80ae9cfcbceb3420/nixos/modules/services/misc/tandoor-recipes.nix#L24) argument which is missing. I'm asking you to try adding it locally (to the module) and see if it fixes the SQLite issue.

I tried with `--wdns="${pkg}"` first, which did not work, but `--wdns=/var/lib/tandoor-recipes` does! Thank you! Now the test passes without `sudo`, and with no further changes, so I think it's good to go.
