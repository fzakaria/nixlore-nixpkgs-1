From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sat, 15 Feb 2025 23:11:22 +0000
Message-ID: <378705.rc1957206982@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957206982
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/dns01.nix b/nixos/tests/acme/dns01.nix
> @@ -0,0 +1,98 @@
> [...]
> +    with subtest("Boot and acquire a new cert"):
> +        client.start()
> +        wait_for_running(client)
> +
> +        check_issuer(client, cert, "pebble")
> +        check_domain(client, cert, cert, fail=True)
> +        check_domain(client, cert, "toodeep.nesting." + cert, fail=True)
> +        check_domain(client, cert, "whatever." + cert)

```suggestion
        check_domain(client, cert, f"toodeep.nesting.{cert}", fail=True)
        check_domain(client, cert, f"whatever.{cert}")
```
