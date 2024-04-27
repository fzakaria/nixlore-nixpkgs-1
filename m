From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Sat, 27 Apr 2024 23:14:36 +0000
Message-ID: <262892.rc1581921993@nixpkgs.nixlore.dev>
In-Reply-To: <262892.rc1485568036@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.rc1485568036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1581921993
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

> (this might require `sudo` to switch to the `tandoor_recipes` user).

Does anything actually create the `tandoor_recipes` user? The main Nix file just [sets the service to run as that user](https://github.com/NixOS/nixpkgs/blob/2058a82fb0d09431e0c449bf29ea96c10c821da8/nixos/modules/services/misc/tandoor-recipes.nix#L87), but doesn't create it. And based on the [documentation](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=), it looks like `DynamicUser = true;` means it just creates a random user at runtime.

I tried `machine.succeed(f"su --login tandoor_recipes --command=\"DJANGO_SUPERUSER_PASSWORD='{password}' /var/lib/tandoor-recipes/tandoor-recipes-manage createsuperuser --no-input --username='{username}' --email=nobody@example.com\"")`, and it failed with "This account is currently not available."
