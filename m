From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Wed, 19 Jun 2024 11:51:59 +0000
Message-ID: <262892.rc1646024998@nixpkgs.nixlore.dev>
In-Reply-To: <262892.rc1645936988@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.rc1645936988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1646024998
X-GitHub-Login: l0b0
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

Subtests are only really relevant for the very last `machine.succeed(f"{curl} {url}")` - I'll add those. Everything else is just setup to verify that. If I should be running something other than `succeed`/`wait_for_unit`/etc to clarify that it's setup, feel free to suggest it. But I'd prefer not to change the rest, since it would make for some really confusing test failures if one of the earlier steps fail.

How's this?
