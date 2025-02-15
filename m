From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sat, 15 Feb 2025 22:47:44 +0000
Message-ID: <378705.rc1957204242@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957204242
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -601,6 +603,17 @@ let
> [...]
> +        type = lib.types.nullOr lib.types.str;
> +        inherit (defaultAndText "listenHTTP" null) default defaultText;
> +        example = ":1360";
> +        description = ''
> +          Interface and port to listen on to solve HTTP challenges
> +          in the form [INTERFACE]:PORT.
> +          If you use a port other than 80, you must proxy port 80 to this port.
> +        '';

```suggestion
        description = ''
          Interface and port to listen on to solve HTTP challenges
          in the form `[INTERFACE]:PORT`.
          If you use a port other than 80, you must proxy port 80 to this port.
        '';
```
