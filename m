From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Wed, 19 Jun 2024 11:01:54 +0000
Message-ID: <262892.rc1645935448@nixpkgs.nixlore.dev>
In-Reply-To: <262892.patch.d70be9d21159@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev> <262892.patch.d70be9d21159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#discussion_r1645935448
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tandoor-recipes-script-name.nix b/nixos/tests/tandoor-recipes-script-name.nix
> @@ -0,0 +1,95 @@
> [...]
> +                        break
> +
> +        parser = UrlParser()
> +        parser.feed(logged_in_page)
> +
> +        print(f"Verify that each <a> element's @href URL can be reached: {parser.urls}")
> +        for url in parser.urls:
> +            machine.succeed(f"{curl} {url}")

Ditto.

```suggestion
        for url in parser.urls:
            with subtest(f"Verify that {url} can be reached"):
                machine.succeed(f"{curl} {url}")
```
