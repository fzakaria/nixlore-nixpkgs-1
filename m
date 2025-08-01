From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-away: init module
Date: Fri, 01 Aug 2025 00:57:53 +0000
Message-ID: <414594.rc2246650130@nixpkgs.nixlore.dev>
In-Reply-To: <414594.patch.48d1e4c31ddb@nixpkgs.nixlore.dev>
References: <414594@nixpkgs.nixlore.dev> <414594.patch.48d1e4c31ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414594#discussion_r2246650130
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-away.nix b/nixos/modules/services/networking/go-away.nix
> @@ -0,0 +1,257 @@
> [...]
> +        description = "Go-Away (${if name == "" then "default" else name} instance)";
> +        wantedBy = [ "multi-user.target" ];
> +        wants = lib.lists.optional (
> +          instance.useACMEHost != null
> +        ) "acme-finished-${instance.useACMEHost}.target";
> +        after = [
> +          "network.target"
> +        ] ++ (lib.lists.optional (instance.useACMEHost != null) "acme-${instance.useACMEHost}.service");

Are the dependencies on ACME really necessary? The ACME service runs pretty early already and creates self-signed certificates before the final cert is acquired.

You could instead add `security.acme.certs.${instance.useACMEHost}.reloadServices = [ "go-away-${name}.service ]`, which would be required for cert renewals anyway.
