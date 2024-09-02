From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 485.0.0 -> 490.0.0
Date: Mon, 02 Sep 2024 18:26:33 +0000
Message-ID: <339044.c2325182475@nixpkgs.nixlore.dev>
In-Reply-To: <339044@nixpkgs.nixlore.dev>
References: <339044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339044#issuecomment-2325182475
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During `nixpkgs-review` I had this error.
```
$ nix log /nix/store/81dbf5iy8kps3m9pyhdbxxzcb0v9pmnp-python3.12-boto-2.49.0.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/81dbf5iy8kps3m9pyhdbxxzcb0v9pmnp-python3.12-boto-2.49.0.drv^*'
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/m37zapp6cygab4n6mynnk2b58s73wx6i-boto-2.49.0.tar.gz
source root is boto-2.49.0
setting SOURCE_DATE_EPOCH to timestamp 1531341863 of file boto-2.49.0/setup.cfg
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/3gym2wsgz6jkb4hp998wv649hhpmpqwp-bug-953970_python3.8-compat.patch
patching file tests/unit/utils/test_utils.py
patching file boto/ecs/item.py
applying patch /nix/store/6658p2phplgc5pnxc7xgi1cxdn25hwr4-0005-Don-t-mock-list-subclass.patch
patching file tests/unit/ec2/test_volume.py
substituteStream() in derivation python3.12-boto-2.49.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'boto/dynamodb/types.py')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
/build/boto-2.49.0/boto/__init__.py:1105: SyntaxWarning: invalid escape sequence '\c'
  """
/build/boto-2.49.0/boto/pyami/config.py:98: SyntaxWarning: invalid escape sequence '\s'
  match = re.match("^#import[\s\t]*([^\s^\t]*)[\s\t]*$", line)
Traceback (most recent call last):
  File "/build/boto-2.49.0/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 37, in <module>
    from boto import __version__
  File "/build/boto-2.49.0/boto/__init__.py", line 27, in <module>
    from boto.pyami.config import Config, BotoConfigLocations
  File "/build/boto-2.49.0/boto/pyami/config.py", line 29, in <module>
    from boto.compat import expanduser, ConfigParser, NoOptionError, NoSectionError, StringIO
  File "/build/boto-2.49.0/boto/compat.py", line 52, in <module>
    from boto.vendored.six.moves import filter, http_client, map, _thread, \
ModuleNotFoundError: No module named 'boto.vendored.six.moves'
```
It's related to: https://github.com/boto/boto/issues/3951

I would bet it's related to `gcs-oauth2-boto-plugin` but I can't find the link between `google-cloud-sdk` and this plugin.

Does any of you have any idea what we should do ?
