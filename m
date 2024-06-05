From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Wed, 05 Jun 2024 19:44:06 +0000
Message-ID: <278982.rc1628350528@nixpkgs.nixlore.dev>
In-Reply-To: <278982.rc1628326538@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.rc1628326538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1628350528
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

~~Mhm ok, I need to test it :D I thought that it would be imported into the django settings and from there configure oidc, but I might be wrong.~~
```py
# /nix/store/......-peering-manager-1.8.3/opt/peering-manager/peering_manager/settings.py
# ...
# Import configuration parameters
config_path = os.getenv("PEERINGMANAGER_CONFIGURATION", "peering_manager.configuration")
try:
    configuration = importlib.import_module(config_path)
except ModuleNotFoundError as e:
    if getattr(e, "name") == config_path:
        raise ImproperlyConfigured(
            f"Specified configuration module ({config_path}) not found. Please define peering_manager/configuration.py per the documentation, or specify an alternate module in the PEERINGMANAGER_CONFIGURATION environment variable."
        )
    raise

# ...

try:
    from peering_manager.oidc_config import *

    OIDC_CONFIGURED = True
except ImportError:
    OIDC_CONFIGURED = False


def generate_username(email):
    return unicodedata.normalize("NFKC", email)[:150]


OIDC_USERNAME_ALGO = generate_username

if OIDC_CONFIGURED:
    AUTHENTICATION_BACKENDS = [
        "mozilla_django_oidc.auth.OIDCAuthenticationBackend",
        "django.contrib.auth.backends.ModelBackend",
    ]
    INSTALLED_APPS.insert(2, "mozilla_django_oidc")
    MIDDLEWARE.insert(5, "mozilla_django_oidc.middleware.SessionRefresh")

```
~~If I had built mozilla-django-oidc, I would access the variable from the middleware directly with `django.conf.settings.OIDC_RP_CLIENT_SECRET and not try to read it again from the file... But as I said, I haven't checked that yet.~~
