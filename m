From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Wed, 05 Jun 2024 19:35:40 +0000
Message-ID: <278982.rc1628342434@nixpkgs.nixlore.dev>
In-Reply-To: <278982.rc1628326538@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.rc1628326538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1628342434
X-GitHub-Login: NetaliDev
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

This just imports everything from the `oidc_config.py`, but not the other way around. The settings from the `configuration.py` are imported selectively like this (just a small snippet):
```python
CORS_ORIGIN_ALLOW_ALL = getattr(configuration, "CORS_ORIGIN_ALLOW_ALL", False)
CORS_ORIGIN_REGEX_WHITELIST = getattr(configuration, "CORS_ORIGIN_REGEX_WHITELIST", [])
CORS_ORIGIN_WHITELIST = getattr(configuration, "CORS_ORIGIN_WHITELIST", [])
CSRF_COOKIE_NAME = getattr(configuration, "CSRF_COOKIE_NAME", "csrftoken")
CSRF_COOKIE_SECURE = getattr(configuration, "CSRF_COOKIE_SECURE", False)
CSRF_TRUSTED_ORIGINS = getattr(configuration, "CSRF_TRUSTED_ORIGINS", [])
DEBUG = getattr(configuration, "DEBUG", False)
LOGGING = getattr(configuration, "LOGGING", {})
REDIS = getattr(configuration, "REDIS", {})
```

And since `OIDC_RP_CLIENT_SECRET` isn't explicitly imported from the `configuration.py`, I think this won't work.
