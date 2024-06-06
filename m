From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Thu, 06 Jun 2024 13:36:05 +0000
Message-ID: <278982.c2152527970@nixpkgs.nixlore.dev>
In-Reply-To: <278982@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#issuecomment-2152527970
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python import error for tests; fixed by adjusting python path as suggested in yu-re-ka's comment
<pre>
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Running phase: installCheckPhase
Traceback (most recent call last):
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/bin/.django-admin-wrapped", line 9, in <module>
    sys.exit(execute_from_command_line())
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/lib/python3.12/site-packages/django/core/management/__init__.py", line 442, in execute_from_command_line
    utility.execute()
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/lib/python3.12/site-packages/django/core/management/__init__.py", line 436, in execute
    self.fetch_command(subcommand).run_from_argv(self.argv)
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/lib/python3.12/site-packages/django/core/management/commands/test.py", line 24, in run_from_argv
    super().run_from_argv(argv)
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/lib/python3.12/site-packages/django/core/management/base.py", line 404, in run_from_argv
    parser = self.create_parser(argv[0], argv[1])
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/lib/python3.12/site-packages/django/core/management/base.py", line 367, in create_parser
    self.add_arguments(parser)
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/lib/python3.12/site-packages/django/core/management/commands/test.py", line 54, in add_arguments
    test_runner_class = get_runner(settings, self.test_runner)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/lib/python3.12/site-packages/django/test/utils.py", line 388, in get_runner
    test_runner_class = test_runner_class or settings.TEST_RUNNER
                                             ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/lib/python3.12/site-packages/django/conf/__init__.py", line 102, in __getattr__
    self._setup(name)
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/lib/python3.12/site-packages/django/conf/__init__.py", line 89, in _setup
    self._wrapped = Settings(settings_module)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a4jv5jy6hlz40lhgkk2zrxvy0nhclm64-python3.12-django-4.2.12/lib/python3.12/site-packages/django/conf/__init__.py", line 217, in __init__
    mod = importlib.import_module(self.SETTINGS_MODULE)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/c7ycrgwv039nqglbif98yggx211sdbcl-python3-3.12.3/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1310, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'tests'
</pre>
I don't know why this is not working...
