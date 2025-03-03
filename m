From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Mon, 03 Mar 2025 13:05:28 +0000
Message-ID: <386167.rc1977488521@nixpkgs.nixlore.dev>
In-Reply-To: <386167.patch.e63f075ad8e7@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev> <386167.patch.e63f075ad8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#discussion_r1977488521
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tandoor-recipes-media.nix b/nixos/tests/tandoor-recipes-media.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +    testScript = # python
> +      ''
> +        machine.wait_for_unit("tandoor-recipes.service")
> +        machine.wait_for_open_port(8080)
> +
> +        # The media folder shouldn't contain the database. Subsequently it should
> +        # not get served. Therefore this command should fail.

```suggestion
        # not get served, resulting in a 404.
```
