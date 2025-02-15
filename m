From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sat, 15 Feb 2025 23:14:48 +0000
Message-ID: <378705.rc1957207226@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957207226
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -0,0 +1,199 @@
> [...]
> +          security.acme.certs = {
> +            "${config.networking.fqdn}" = {
> +              extraDomainNames = [
> +                "builtin-alt.${domain}"
> +              ];
> +            };
> +            # We can assume that if renewal succeeds that the account creation leader
> +            # logic is working, since only one service could bind to port 80 at the same time.

Looks like a typo
```suggestion
            # We can assume that if renewal succeeds then the account creation leader
            # logic is working, since only one service could bind to port 80 at the same time.
```
