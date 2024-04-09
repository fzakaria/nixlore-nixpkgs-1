From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin4 test suite fails on MacOS running aarch64 cpus
Date: Tue, 09 Apr 2024 09:42:46 +0000
Message-ID: <281214.c2044588292@nixpkgs.nixlore.dev>
In-Reply-To: <281214@nixpkgs.nixlore.dev>
References: <281214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281214#issuecomment-2044588292
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it fails due to an error on macOS keyring:
```
pgadmin> runTest (pgadmin.browser.server_groups.servers.tests.test_all_server_get.AllServersGetTestCase.runTest)
pgadmin> Get the all children of server ... 2024-04-09 09:08:41,738: ERROR      pgadmin:        Can't store password on keychain: (-61, 'Unknown Error')
pgadmin> Traceback (most recent call last):
pgadmin>   File "/nix/store/gakb84k1cc699r9hip9wipn31570w75w-python3.11-keyring-24.3.1/lib/python3.11/site-packages/keyring/backends/macOS/__init__.py", line 52, in set_password
pgadmin>     api.set_generic_password(self.keychain, service, username, password)
pgadmin>   File "/nix/store/gakb84k1cc699r9hip9wipn31570w75w-python3.11-keyring-24.3.1/lib/python3.11/site-packages/keyring/backends/macOS/api.py", line 162, in set_generic_password
pgadmin>     Error.raise_for_status(status)
pgadmin>   File "/nix/store/gakb84k1cc699r9hip9wipn31570w75w-python3.11-keyring-24.3.1/lib/python3.11/site-packages/keyring/backends/macOS/api.py", line 115, in raise_for_status
pgadmin>     raise cls(status, "Unknown Error")
pgadmin> keyring.backends.macOS.api.Error: (-61, 'Unknown Error')
pgadmin>
pgadmin> During handling of the above exception, another exception occurred:
pgadmin>
pgadmin> Traceback (most recent call last):
pgadmin>   File "/private/tmp/nix-build-pgadmin-8.5.drv-2/source/pip-build/pgadmin4/pgadmin/browser/server_groups/servers/__init__.py", line 1313, in create
pgadmin>     keyring.set_password(
pgadmin>   File "/nix/store/gakb84k1cc699r9hip9wipn31570w75w-python3.11-keyring-24.3.1/lib/python3.11/site-packages/keyring/core.py", line 61, in set_password
pgadmin>     get_keyring().set_password(service_name, username, password)
pgadmin>   File "/nix/store/gakb84k1cc699r9hip9wipn31570w75w-python3.11-keyring-24.3.1/lib/python3.11/site-packages/keyring/backends/macOS/__init__.py", line 24, in wrapper
pgadmin>     return func(self, *args, **kwargs)
pgadmin>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
pgadmin>   File "/nix/store/gakb84k1cc699r9hip9wipn31570w75w-python3.11-keyring-24.3.1/lib/python3.11/site-packages/keyring/backends/macOS/__init__.py", line 56, in set_password
pgadmin>     raise PasswordSetError("Can't store password on keychain: " "{}".format(e))
pgadmin> keyring.errors.PasswordSetError: Can't store password on keychain: (-61, 'Unknown Error')
```
This fails for me for both `x86_64-darwin` and `aarch64-darwin`.
Will look into it
