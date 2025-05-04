From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: 0.49.4 -> 0.50.39
Date: Sun, 04 May 2025 20:05:33 +0000
Message-ID: <401277.c2849394048@nixpkgs.nixlore.dev>
In-Reply-To: <401277@nixpkgs.nixlore.dev>
References: <401277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401277#issuecomment-2849394048
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with `nixpkgs.url = "github:r-ryantm/nixpkgs/auto-update/changedetection-io";`

And there are still missing dependencies:

```bash
$ journalctl -u changedetection-io.service
May 04 20:01:51 nixos changedetection.py[17812]: Traceback (most recent call last):
May 04 20:01:51 nixos changedetection.py[17812]:   File "/nix/store/m1d4yijn2i5c4fqg90jvbxz83zch9fbj-changedetection-io-0.49.15/bin/.changedetection.py-wrapped", line 9, in >
May 04 20:01:51 nixos changedetection.py[17812]:     changedetectionio.main()
May 04 20:01:51 nixos changedetection.py[17812]:   File "/nix/store/m1d4yijn2i5c4fqg90jvbxz83zch9fbj-changedetection-io-0.49.15/lib/python3.12/site-packages/changedetectioni>
May 04 20:01:51 nixos changedetection.py[17812]:     app = changedetection_app(app_config, datastore)
May 04 20:01:51 nixos changedetection.py[17812]:           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
May 04 20:01:51 nixos changedetection.py[17812]:   File "/nix/store/m1d4yijn2i5c4fqg90jvbxz83zch9fbj-changedetection-io-0.49.15/lib/python3.12/site-packages/changedetectioni>
May 04 20:01:51 nixos changedetection.py[17812]:     from changedetectionio.blueprint.imports import construct_blueprint as construct_import_blueprint
May 04 20:01:51 nixos changedetection.py[17812]:   File "/nix/store/m1d4yijn2i5c4fqg90jvbxz83zch9fbj-changedetection-io-0.49.15/lib/python3.12/site-packages/changedetectioni>
May 04 20:01:51 nixos changedetection.py[17812]:     from changedetectionio.blueprint.imports.importer import (
May 04 20:01:51 nixos changedetection.py[17812]:   File "/nix/store/m1d4yijn2i5c4fqg90jvbxz83zch9fbj-changedetection-io-0.49.15/lib/python3.12/site-packages/changedetectioni>
May 04 20:01:51 nixos changedetection.py[17812]:     from changedetectionio.forms import validate_url
May 04 20:01:51 nixos changedetection.py[17812]:   File "/nix/store/m1d4yijn2i5c4fqg90jvbxz83zch9fbj-changedetection-io-0.49.15/lib/python3.12/site-packages/changedetectioni>
May 04 20:01:51 nixos changedetection.py[17812]:     from changedetectionio.conditions.form import ConditionFormRow
May 04 20:01:51 nixos changedetection.py[17812]:   File "/nix/store/m1d4yijn2i5c4fqg90jvbxz83zch9fbj-changedetection-io-0.49.15/lib/python3.12/site-packages/changedetectioni>
May 04 20:01:51 nixos changedetection.py[17812]:     from json_logic.builtins import BUILTINS
May 04 20:01:51 nixos changedetection.py[17812]: ModuleNotFoundError: No module named 'json_logic'
```
