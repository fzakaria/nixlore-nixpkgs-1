From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 31 Jan 2024 11:19:06 +0000
Message-ID: <278454.c1918906245@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1918906245
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `tzdata` to `propagatedBuildInputs` locally, I get another error when trying to build the package:
```
Running phase: pytestCheckPhase
Executing pytestCheckPhase
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/conftest.py:13: in <module>
    from mealie.app import app
mealie/app.py:6: in <module>
    from mealie.core.config import get_app_settings
mealie/core/config.py:7: in <module>
    from mealie.core.settings import app_settings_constructor
mealie/core/settings/__init__.py:2: in <module>
    from .settings import *
mealie/core/settings/settings.py:4: in <module>
    from pydantic import BaseSettings, NoneStr, validator
/nix/store/7x4przi4fv2v8z6ywkp798jknr5q18gz-python3.11-pydantic-2.5.2/lib/python3.11/site-packages/pydantic/__init__.py:363: in __getattr__
    return _getattr_migration(attr_name)
/nix/store/7x4przi4fv2v8z6ywkp798jknr5q18gz-python3.11-pydantic-2.5.2/lib/python3.11/site-packages/pydantic/_migration.py:296: in wrapper
    raise PydanticImportError(
E   pydantic.errors.PydanticImportError: `BaseSettings` has been moved to the `pydantic-settings` package. See https://docs.pydantic.dev/2.5/migration/#basesettings-has-moved-to-pydantic-settings for more details.
E
E   For further information visit https://errors.pydantic.dev/2.5/u/import-error
/nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/qva7g1gcnyicd09aad6x0liklsc1680r-python3.11-mealie-1.0.0-RC2.drv' failed with exit code 4;
       last 10 log lines:
       > mealie/core/settings/settings.py:4: in <module>
       >     from pydantic import BaseSettings, NoneStr, validator
       > /nix/store/7x4przi4fv2v8z6ywkp798jknr5q18gz-python3.11-pydantic-2.5.2/lib/python3.11/site-packages/pydantic/__init__.py:363: in __getattr__
       >     return _getattr_migration(attr_name)
       > /nix/store/7x4przi4fv2v8z6ywkp798jknr5q18gz-python3.11-pydantic-2.5.2/lib/python3.11/site-packages/pydantic/_migration.py:296: in wrapper
       >     raise PydanticImportError(
       > E   pydantic.errors.PydanticImportError: `BaseSettings` has been moved to the `pydantic-settings` package. See https://docs.pydantic.dev/2.5/migration/#basesettings-has-moved-to-pydantic-settings for more details.
       > E
       > E   For further information visit https://errors.pydantic.dev/2.5/u/import-error
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/qva7g1gcnyicd09aad6x0liklsc1680r-python3.11-mealie-1.0.0-RC2.drv'.
error: 1 dependencies of derivation '/nix/store/a44bv405bllgjgd632ngjgc0i3q9n9im-review-shell.drv' failed to build
```
