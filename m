From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus/exporters/nut: export all variables by default
Date: Tue, 10 Nov 2026 15:46:56 +0000
Message-ID: <411147.rc4527035897@nixpkgs.nixlore.dev>
In-Reply-To: <411147.patch.986178540172@nixpkgs.nixlore.dev>
References: <411147@nixpkgs.nixlore.dev> <411147.patch.986178540172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411147#discussion_r4527035897
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nut.nix b/nixos/modules/services/monitoring/prometheus/exporters/nut.nix
> @@ -67,11 +67,9 @@ in
> [...]
>          ${optionalString (cfg.nutUser != "") "--nut.username=${cfg.nutUser}"} \
> -        ${
> -          optionalString (
> -            cfg.nutVariables != [ ]
> -          ) "--nut.vars_enable=${concatStringsSep "," cfg.nutVariables}"
> -        } \
> +        "--nut.vars_enable=${
> +          if cfg.nutVariables != [ ] then (concatStringsSep "," cfg.nutVariables) else " "

Why is this a string with a single space?

Wouldn't this work too?


```suggestion
          lib.optionalString (cfg.nutVariables != [ ]) (concatStringsSep "," cfg.nutVariables)
```
