From: "ninjapanzer" <ninjapanzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: from 1.90 -> 1.98 | for bugfix related to sam init
Date: Mon, 16 Oct 2023 00:22:10 +0000
Message-ID: <261301.c1763552717@nixpkgs.nixlore.dev>
In-Reply-To: <261301@nixpkgs.nixlore.dev>
References: <261301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261301#issuecomment-1763552717
X-GitHub-Login: ninjapanzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based off changes from https://github.com/NixOS/nixpkgs/pull/249774

But excluding boto-3 as it causes a runtime error
```bash
$ sam init
2023-10-15 19:50:14 Command 'init' is not configured correctly. Unable to import 'samcli.commands.init'
Traceback (most recent call last):
  File "/nix/store/cka69fbkgz5wg3jgjp7ijg56wamiag20-aws-sam-cli-1.95.0/lib/python3.10/site-packages/samcli/cli/command.py", line 263, in get_command
    mod = importlib.import_module(pkg_name)
  File "/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/cka69fbkgz5wg3jgjp7ijg56wamiag20-aws-sam-cli-1.95.0/lib/python3.10/site-packages/samcli/commands/init/__init__.py", line 4, in <module>
    from .command import cli
  File "/nix/store/cka69fbkgz5wg3jgjp7ijg56wamiag20-aws-sam-cli-1.95.0/lib/python3.10/site-packages/samcli/commands/init/command.py", line 10, in <module>
    from samcli.cli.cli_config_file import ConfigProvider, configuration_option
  File "/nix/store/cka69fbkgz5wg3jgjp7ijg56wamiag20-aws-sam-cli-1.95.0/lib/python3.10/site-packages/samcli/cli/cli_config_file.py", line 20, in <module>
    from samcli.lib.config.samconfig import DEFAULT_CONFIG_FILE_NAME, DEFAULT_ENV, SamConfig
  File "/nix/store/cka69fbkgz5wg3jgjp7ijg56wamiag20-aws-sam-cli-1.95.0/lib/python3.10/site-packages/samcli/lib/config/samconfig.py", line 11, in <module>
    from samcli.lib.config.file_manager import FILE_MANAGER_MAPPER
  File "/nix/store/cka69fbkgz5wg3jgjp7ijg56wamiag20-aws-sam-cli-1.95.0/lib/python3.10/site-packages/samcli/lib/config/file_manager.py", line 13, in <module>
    from ruamel.yaml import YAML, YAMLError
ModuleNotFoundError: No module named 'ruamel.yaml'
Usage: sam [OPTIONS] COMMAND [ARGS]...
Try 'sam -h' for help.

Error: No such command 'init'.
```
/cc @anthonyroussel
