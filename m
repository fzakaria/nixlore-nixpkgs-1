From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tandoor-recipes: fix `django-allauth`
Date: Thu, 09 Nov 2023 17:52:22 +0000
Message-ID: <266469.rc1388374647@nixpkgs.nixlore.dev>
In-Reply-To: <266469.rc1388343321@nixpkgs.nixlore.dev>
References: <266469@nixpkgs.nixlore.dev> <266469.rc1388343321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266469#discussion_r1388374647
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tandoor-recipes.nix b/nixos/tests/tandoor-recipes.nix
> @@ -21,7 +21,11 @@ import ./make-test-python.nix ({ lib, ... }: {
>        ensureUsers = [
>          {
>            name = "tandoor_recipes";
> -          ensurePermissions."DATABASE tandoor_recipes" = "ALL PRIVILEGES";
> +          ensurePermissions = {
> +            "DATABASE tandoor_recipes" = "ALL PRIVILEGES";
> +            # Needed for running migrations
> +            "SCHEMA public" = "ALL PRIVILEGES";

This doesn't sound like a good "solution" to document in a test, putting this on draft until I can change the test to use SQLite.

This can be reverted once work on #266270 is done.
