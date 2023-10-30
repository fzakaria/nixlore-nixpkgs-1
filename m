From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: 2.53.0 -> 2.53.1, dependency cleanup
Date: Mon, 30 Oct 2023 21:42:45 +0000
Message-ID: <263909.c1786094089@nixpkgs.nixlore.dev>
In-Reply-To: <263909@nixpkgs.nixlore.dev>
References: <263909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263909#issuecomment-1786094089
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails in a different way, it's missing something else, it seems this `azure.mgmt.netapp.models` @mdarocha

 self-test fails on 2.53.0
<pre>
Executing pypaInstallPhase
Successfully installed azure_cli-2.53.0-py3-none-any.whl
Finished executing pypaInstallPhase
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z8paqcbkhsgkl7l3z4zlhgw3q11nipvp-python3.11-azure-cli-2.53.0
checking for references to /build/ in /nix/store/z8paqcbkhsgkl7l3z4zlhgw3q11nipvp-python3.11-azure-cli-2.53.0...
patching script interpreter paths in /nix/store/z8paqcbkhsgkl7l3z4zlhgw3q11nipvp-python3.11-azure-cli-2.53.0
stripping (with command strip and flags -S -p) in  /nix/store/z8paqcbkhsgkl7l3z4zlhgw3q11nipvp-python3.11-azure-cli-2.53.0/lib /nix/store/z8paqcbkhsgkl7l3z4zlhgw3q11nipvp-python3.11-azure-cli-2.53.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/gwcdq1d3hi38k0az2xhgwa0599lvz006-python3.11-azure-cli-2.53.0-dist
checking for references to /build/ in /nix/store/gwcdq1d3hi38k0az2xhgwa0599lvz006-python3.11-azure-cli-2.53.0-dist...
patching script interpreter paths in /nix/store/gwcdq1d3hi38k0az2xhgwa0599lvz006-python3.11-azure-cli-2.53.0-dist
Rewriting #!/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/bin/python3.11 to #!/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5
wrapping `/nix/store/z8paqcbkhsgkl7l3z4zlhgw3q11nipvp-python3.11-azure-cli-2.53.0/bin/az'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
azure-cli                         2.53.0

core                              2.53.0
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
cannot import name 'VolumeBackupProperties' from 'azure.mgmt.netapp.models' (/nix/store/bghnp0m5g4cnnypc3v85vldffc32bjf0-python3.11-azure-mgmt-netapp-11.0.0/lib/python3.11/site-packages/azure/mgmt/netapp/models/__init__.py)
Traceback (most recent call last):
  File "/nix/store/rill3bg15gglps3jvkmk8jip4dpcbx2m-python3.11-knack-0.11.0/lib/python3.11/site-packages/knack/cli.py", line 233, in invoke
    cmd_result = self.invocation.execute(args)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 663, in execute
    raise ex
  File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 726, in _run_jobs_serially
    results.append(self._run_job(expanded_arg, cmd_copy))
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 697, in _run_job
    result = cmd_copy(params)
             ^^^^^^^^^^^^^^^^
  File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 333, in __call__
    return self.handler(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 121, in handler
    return op(**command_args)
           ^^^^^^^^^^^^^^^^^^
  File "/build/azure-cli-2.53.0-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 183, in check_cli
    raise ex
  File "/build/azure-cli-2.53.0-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 178, in check_cli
    create_invoker_and_load_cmds_and_args(cmd.cli_ctx)
  File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/file_util.py", line 74, in create_invoker_and_load_cmds_and_args
    invoker.commands_loader.load_arguments()
  File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/__init__.py", line 516, in load_arguments
    cmd.load_arguments()  # this loads the arguments via reflection
    ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 318, in load_arguments
    super(AzCliCommand, self).load_arguments()
  File "/nix/store/rill3bg15gglps3jvkmk8jip4dpcbx2m-python3.11-knack-0.11.0/lib/python3.11/site-packages/knack/commands.py", line 104, in load_arguments
    cmd_args = self.arguments_loader()
               ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 125, in arguments_loader
    op = self.get_op_handler(self.op_path)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 59, in get_op_handler
    handler = import_module(mod_to_import)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/build/azure-cli-2.53.0-src/src/azure-cli/azure/cli/command_modules/netappfiles/custom.py", line 10, in <module>
    from azure.mgmt.netapp.models import ActiveDirectory, NetAppAccount, NetAppAccountPatch, CapacityPool, \
ImportError: cannot import name 'VolumeBackupProperties' from 'azure.mgmt.netapp.models' (/nix/store/bghnp0m5g4cnnypc3v85vldffc32bjf0-python3.11-azure-mgmt-netapp-11.0.0/lib/python3.11/site-packages/azure/mgmt/netapp/models/__init__.py)
To check existing issues, please visit: https://github.com/Azure/azure-cli/issues
error: builder for '/nix/store/fzhmkm8a4kd1fs07m07h868xwbr4wcd7-python3.11-azure-cli-2.53.0.drv' failed with exit code 1;
       last 25 log lines:
       >     ^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/__init__.py", line 318, in load_arguments
       >     super(AzCliCommand, self).load_arguments()
       >   File "/nix/store/rill3bg15gglps3jvkmk8jip4dpcbx2m-python3.11-knack-0.11.0/lib/python3.11/site-packages/knack/commands.py", line 104, in load_arguments
       >     cmd_args = self.arguments_loader()
       >                ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 125, in arguments_loader
       >     op = self.get_op_handler(self.op_path)
       >          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/gl6k18x08m4rbwmk9869dcqr2k1dq5sf-python3.11-azure-cli-core-2.53.0/lib/python3.11/site-packages/azure/cli/core/commands/command_operation.py", line 59, in get_op_handler
       >     handler = import_module(mod_to_import)
       >               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/importlib/__init__.py", line 126, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/build/azure-cli-2.53.0-src/src/azure-cli/azure/cli/command_modules/netappfiles/custom.py", line 10, in <module>
       >     from azure.mgmt.netapp.models import ActiveDirectory, NetAppAccount, NetAppAccountPatch, CapacityPool, \
       > ImportError: cannot import name 'VolumeBackupProperties' from 'azure.mgmt.netapp.models' (/nix/store/bghnp0m5g4cnnypc3v85vldffc32bjf0-python3.11-azure-mgmt-netapp-11.0.0/lib/python3.11/site-packages/azure/mgmt/netapp/models/__init__.py)
       > To check existing issues, please visit: https://github.com/Azure/azure-cli/issues
       For full logs, run 'nix log /nix/store/fzhmkm8a4kd1fs07m07h868xwbr4wcd7-python3.11-azure-cli-2.53.0.drv'.
</pre>
