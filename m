From: "itpropro" <itpropro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: Could not start dynamically linked executable: /home/<user>/.azure/bin/bicep
Date: Tue, 02 Sep 2025 06:37:06 +0000
Message-ID: <279870.c3243983170@nixpkgs.nixlore.dev>
In-Reply-To: <279870@nixpkgs.nixlore.dev>
References: <279870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279870#issuecomment-3243983170
X-GitHub-Login: itpropro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This worked for me
>
> shell.nix
>
> {pkgs ? import <nixpkgs> {}}: let
>   fhs = pkgs.buildFHSUserEnv {
>     name = "azure-fhs";
>     targetPkgs = pkgs: (with pkgs; [
>       azure-cli
>       openssl
>       direnv
>       zlib
>       # Add other dependencies if needed
>     ]);
>   };
> in
>   fhs.env
>
> then either
>
> create an `.envrc` with the following:
>
> ```
> use nix
> ```
>
> or simply:
>
> nix-shell ./shell.nix

Doesn't work anymore unfortunately, as the azure-cli build is now completely broken:
```
Error occurred loading commands!

The command failed with an unexpected error. Here is the traceback:
Attribute managed_clusters does not exist.
Traceback (most recent call last):
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/profiles/_shared.py", line 299, in __getattr__
    return self._operations_groups_value[item]
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
KeyError: 'managed_clusters'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/ai8v427i2jwj997k8v0sm72zaxc8grcr-python3.13-knack-0.12.0/lib/python3.13/site-packages/knack/cli.py", line 233, in invoke
    cmd_result = self.invocation.execute(args)
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 666, in execute
    raise ex
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 734, in _run_jobs_serially
    results.append(self._run_job(expanded_arg, cmd_copy))
                   ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 703, in _run_job
    result = cmd_copy(params)
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 336, in __call__
    return self.handler(*args, **kwargs)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 120, in handler
    return op(**command_args)
  File "/build/azure-cli-2.75.0-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 245, in check_cli
    raise ex
  File "/build/azure-cli-2.75.0-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 240, in check_cli
    create_invoker_and_load_cmds_and_args(cmd.cli_ctx)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/file_util.py", line 74, in create_invoker_and_load_cmds_and_args
    invoker.commands_loader.load_arguments()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/__init__.py", line 548, in load_arguments
    cmd.load_arguments()  # this loads the arguments via reflection
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 321, in load_arguments
    super().load_arguments()
    ~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/ai8v427i2jwj997k8v0sm72zaxc8grcr-python3.13-knack-0.12.0/lib/python3.13/site-packages/knack/commands.py", line 104, in load_arguments
    cmd_args = self.arguments_loader()
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 124, in arguments_loader
    op = self.get_op_handler(self.op_path)
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 54, in get_op_handler
    get_versioned_sdk_path(self.cli_ctx.cloud.profile, rt,
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                           operation_group=self.operation_group))
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/profiles/_shared.py", line 503, in get_versioned_sdk_path
    api_version = getattr(api_version, operation_group)
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/profiles/_shared.py", line 301, in __getattr__
    raise AttributeError('Attribute {} does not exist.'.format(item))
AttributeError: Attribute managed_clusters does not exist.
```
