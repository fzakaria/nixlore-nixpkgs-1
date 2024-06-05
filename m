From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Wed, 05 Jun 2024 20:09:03 +0000
Message-ID: <278982.rc1628375584@nixpkgs.nixlore.dev>
In-Reply-To: <278982.rc1628326538@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.rc1628326538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1628375584
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peering-manager.nix b/nixos/modules/services/web-apps/peering-manager.nix
> @@ -171,9 +199,18 @@ in {
>        '' + lib.optionalString (cfg.peeringdbApiKeyFile != null) ''
>          with open("${cfg.peeringdbApiKeyFile}", "r") as file:
>            PEERINGDB_API_KEY = file.readline()
> +      '' + lib.optionalString (cfg.enableOidc && cfg.oidcSecretFile != null) ''
> +        with open("${cfg.oidcSecretFile}", "r") as file:
> +          OIDC_RP_CLIENT_SECRET = file.readline()

![image](https://github.com/NixOS/nixpkgs/assets/26925347/8e86281f-e114-4b3c-b431-72fdc5b965dd)
Okkkkkkay... Maybe you're right :) I will think about another solution
