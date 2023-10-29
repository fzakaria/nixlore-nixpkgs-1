From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: 2.53.0 -> 2.53.1, dependency cleanup
Date: Sun, 29 Oct 2023 22:40:10 +0000
Message-ID: <263909.c1784251525@nixpkgs.nixlore.dev>
In-Reply-To: <263909@nixpkgs.nixlore.dev>
References: <263909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263909#issuecomment-1784251525
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into issues during the self-test of the CLI, with version 2.53.1 and 2.53.0, does the self-test on 2.53.0 work on your side @mdarocha ?

Logs of azure-cli 2.53.1
<pre>
running install tests
azure-cli                         2.53.1

core                              2.53.1
telemetry                          1.1.0

Dependencies:
msal                              1.24.0
azure-mgmt-resource             23.1.0b2

Python location '/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/bin/python3.11'
Extensions directory '/build/.azure/cliextensions'

Python (Linux) 3.11.5 (main, Aug 24 2023, 12:23:19) [GCC 12.3.0]

Legal docs and information: aka.ms/AzureCliLegal

Unable to check if your CLI is up-to-date. Check your internet connection.
This command has been deprecated and will be removed in a future release.
Running CLI self-test.

Loading all commands and arguments...
Error occurred loading commands!

The command failed with an unexpected error. Here is the traceback:
The operation 'azure.mgmt.cdn.operations#CustomDomainsOperations.disable_custom_https' is invalid.
Traceback (most recent call last):
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 61, in get_op_handler
    handler = getattr(handler, part)
              ^^^^^^^^^^^^^^^^^^^^^^
AttributeError: type object 'CustomDomainsOperations' has no attribute 'disable_custom_https'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/rill3bg15gglps3jvkmk8jip4dpcbx2m-python3.11-knack-0.11.0/lib/python3.11/site-packages/knack/cli.py", line 233, in invoke
    cmd_result = self.invocation.execute(args)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 663, in execute
    raise ex
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 726, in _run_jobs_serially
    results.append(self._run_job(expanded_arg, cmd_copy))
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 697, in _run_job
    result = cmd_copy(params)
             ^^^^^^^^^^^^^^^^
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 333, in __call__
    return self.handler(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 121, in handler
    return op(**command_args)
           ^^^^^^^^^^^^^^^^^^
  File "/build/azure-cli-2.53.1-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 183, in check_cli
    raise ex
  File "/build/azure-cli-2.53.1-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 178, in check_cli
    create_invoker_and_load_cmds_and_args(cmd.cli_ctx)
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/file_util.py", line 74, in create_invoker_and_load_cmds_and_args
    invoker.commands_loader.load_arguments()
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/__init__.py", line 516, in load_arguments
    cmd.load_arguments()  # this loads the arguments via reflection
    ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 318, in load_arguments
    super(AzCliCommand, self).load_arguments()
  File "/nix/store/rill3bg15gglps3jvkmk8jip4dpcbx2m-python3.11-knack-0.11.0/lib/python3.11/site-packages/knack/commands.py", line 104, in load_arguments
    cmd_args = self.arguments_loader()
               ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 125, in arguments_loader
    op = self.get_op_handler(self.op_path)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 66, in get_op_handler
    raise ValueError("The operation '{}' is invalid.".format(op_path))
ValueError: The operation 'azure.mgmt.cdn.operations#CustomDomainsOperations.disable_custom_https' is invalid.
To check existing issues, please visit: https://github.com/Azure/azure-cli/issues
error: builder for '/nix/store/fdxwv80crv38w841flbvjaa91m23yldf-python3.11-azure-cli-2.53.1.drv' failed with exit code 1;
       last 25 log lines:
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 121, in handler
       >     return op(**command_args)
       >            ^^^^^^^^^^^^^^^^^^
       >   File "/build/azure-cli-2.53.1-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 183, in check_cli
       >     raise ex
       >   File "/build/azure-cli-2.53.1-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 178, in check_cli
       >     create_invoker_and_load_cmds_and_args(cmd.cli_ctx)
       >   File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/file_util.py", line 74, in create_invoker_and_load_cmds_and_args
       >     invoker.commands_loader.load_arguments()
       >   File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/__init__.py", line 516, in load_arguments
       >     cmd.load_arguments()  # this loads the arguments via reflection
       >     ^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 318, in load_arguments
       >     super(AzCliCommand, self).load_arguments()
       >   File "/nix/store/rill3bg15gglps3jvkmk8jip4dpcbx2m-python3.11-knack-0.11.0/lib/python3.11/site-packages/knack/commands.py", line 104, in load_arguments
       >     cmd_args = self.arguments_loader()
       >                ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 125, in arguments_loader
       >     op = self.get_op_handler(self.op_path)
       >          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/j4sjfi57nhd0kp54ww6ipxfhgcxdrx3m-python3.11-azure-cli-core-2.53.1/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 66, in get_op_handler
       >     raise ValueError("The operation '{}' is invalid.".format(op_path))
       > ValueError: The operation 'azure.mgmt.cdn.operations#CustomDomainsOperations.disable_custom_https' is invalid.
       > To check existing issues, please visit: https://github.com/Azure/azure-cli/issues
       For full logs, run 'nix log /nix/store/fdxwv80crv38w841flbvjaa91m23yldf-python3.11-azure-cli-2.53.1.drv'.
</pre>

I have tracked the argument/operation that's failing back to this reference upstream : https://github.com/Azure/azure-cli/blob/azure-cli-2.53.1/src/azure-cli/azure/cli/command_modules/cdn/commands.py#L229
But I have no idea why it is failing.
