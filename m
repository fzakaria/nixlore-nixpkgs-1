From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Wed, 19 Jun 2024 11:02:46 +0000
Message-ID: <262892.rc1645936988@nixpkgs.nixlore.dev>
In-Reply-To: <262892.patch.d70be9d21159@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.patch.d70be9d21159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1645936988
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tandoor-recipes-script-name.nix b/nixos/tests/tandoor-recipes-script-name.nix
> @@ -0,0 +1,95 @@
> [...]
> +        login_url = f"{base_url}{login_path}"
> +
> +        cookie_jar_path = "/tmp/cookies.txt"
> +        curl = f"curl --cookie {cookie_jar_path} --cookie-jar {cookie_jar_path} --fail --header 'Origin: {origin_url}' --show-error --silent"
> +
> +        print("Wait for the service to respond")
> +        machine.wait_for_unit("tandoor-recipes.service")
> +        machine.wait_until_succeeds(f"{curl} {login_url}")

Use `subtest` please:

```suggestion
        with subtest("Wait for the service to respond"):
            machine.wait_for_unit("tandoor-recipes.service")
            machine.wait_until_succeeds(f"{curl} {login_url}")
```
