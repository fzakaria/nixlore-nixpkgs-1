From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Wed, 19 Jun 2024 11:01:10 +0000
Message-ID: <262892.rc1645934201@nixpkgs.nixlore.dev>
In-Reply-To: <262892.patch.d70be9d21159@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.patch.d70be9d21159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1645934201
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tandoor-recipes-script-name.nix b/nixos/tests/tandoor-recipes-script-name.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +        print("Log in as admin user")
> +        machine.succeed(
> +            f"{curl} --data 'csrfmiddlewaretoken={csrf_token}' --data 'username={username}' --data 'password={password}' {login_url}"
> +        )
> +
> +        print("Get the contents of the logged in main page")
> +        logged_in_page = machine.succeed(f"{curl} --location {base_url}")

Ditto.
