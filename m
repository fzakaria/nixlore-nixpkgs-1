From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Sun, 28 Apr 2024 18:03:47 +0000
Message-ID: <262892.rc1582263468@nixpkgs.nixlore.dev>
In-Reply-To: <262892.rc1485568036@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.rc1485568036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1582263468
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

> And `machine.succeed("/var/lib/tandoor-recipes/tandoor-recipes-manage migrate")` says "django.db.utils.OperationalError: unable to open database file".

So I think your actual issue is not using `sudo /.../tandoor-recipes-manage`. I don't remember having any issues using the manage script on my server. Let me know if you have more issues.

In trying it again locally, I noticed something.

I think I found an issue in my code, with the following message:

```
/var/lib/tandoor-recipes/tandoor-recipes-manage: line 16: UID: readonly variable
```

So it's not using `tandoor_recipes`' `UID`. I _think_ that's fine as it's probably just going to use `root`'s instead, which should have all the correct rights for DB access etc (as I said, I didn't have any issues when I used it)... But that's still not optimal.

---

EDIT: the issue might also be about the working directory: it says "database file" (i.e: the SQLite DB). However you're probably not in the expected CWD when running the manage script. This would stem from not having [`--wdns`, as was discussed in my PR](https://github.com/NixOS/nixpkgs/pull/298168#issuecomment-2015911771).

Having not used the SQLite installation, I did not encounter this error condition. Could you please try adding that argument and test whether you still get the error?
