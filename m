From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.55.0 -> 2.56.0
Date: Sat, 20 Jan 2024 11:28:33 +0000
Message-ID: <281183.c1902070852@nixpkgs.nixlore.dev>
In-Reply-To: <281183@nixpkgs.nixlore.dev>
References: <281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281183#issuecomment-1902070852
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased to include the changes from https://github.com/NixOS/nixpkgs/pull/281213 and added ignores for the [two test files that previously failed](https://github.com/NixOS/nixpkgs/pull/281183#issuecomment-1892560630).
`azure-cli-core` seems to build now, but the `azure-cli` self-check fails:
```
Running CLI self-test.

Loading all commands and arguments...
Error occurred loading commands!

The command failed with an unexpected error. Here is the traceback:
No module named 'azure.mgmt.compute.v2023_09_01'
Traceback (most recent call last):
  File "/nix/store/2kx3ab6hfqk5rbhk76bnliygmin7isvn-python3.11-knack-0.11.0/lib/python3.11/site-packages/knack/cli.py", line 233, in invoke
    cmd_result = self.invocation.execute(args)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 663, in execute
    raise ex
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 726, in _run_jobs_serially
    results.append(self._run_job(expanded_arg, cmd_copy))
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 697, in _run_job
    result = cmd_copy(params)
             ^^^^^^^^^^^^^^^^
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 333, in __call__
    return self.handler(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 121, in handler
    return op(**command_args)
           ^^^^^^^^^^^^^^^^^^
  File "/build/azure-cli-2.56.0-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 183, in check_cli
    raise ex
  File "/build/azure-cli-2.56.0-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 178, in check_cli
    create_invoker_and_load_cmds_and_args(cmd.cli_ctx)
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/file_util.py", line 74, in create_invoker_and_load_cmds_and_args
    invoker.commands_loader.load_arguments()
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/__init__.py", line 516, in load_arguments
    cmd.load_arguments()  # this loads the arguments via reflection
    ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 318, in load_arguments
    super(AzCliCommand, self).load_arguments()
  File "/nix/store/2kx3ab6hfqk5rbhk76bnliygmin7isvn-python3.11-knack-0.11.0/lib/python3.11/site-packages/knack/commands.py", line 104, in load_arguments
    cmd_args = self.arguments_loader()
               ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 282, in arguments_loader
    arguments = self.load_getter_op_arguments(self.getter_op_path)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 70, in load_getter_op_arguments
    op = self.get_op_handler(getter_op_path)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kj31f6d9d7swbl8f6981wniabmcjf4r4-python3.11-azure-cli-core-2.56.0/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 59, in get_op_handler
    handler = import_module(mod_to_import)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/asiphbpiy2gmidfm3xbwcikayhs66289-python3-3.11.7/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1126, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'azure.mgmt.compute.v2023_09_01'
```
