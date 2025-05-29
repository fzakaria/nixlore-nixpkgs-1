From: "eleloi" <eleloi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vectorcode: fails to launch, missing python-dotenv
Date: Thu, 29 May 2025 10:31:39 +0000
Message-ID: <412043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412043
X-GitHub-Login: eleloi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

vectorcode fails with `raise ImportError('python-dotenv is not installed, run pip install pydantic[dotenv]')`

I try to install python3Packages.python-dotenv but don't work.

### Steps to reproduce

add unstable.vectorcode and run with vectorcode init. I tried the stable package too.

### Expected behaviour

I expect to have vectorcode working without errors

### Screenshots

_No response_

### Relevant log output
```console
❯ vectorcode init
WARNING: vectorcode.cli_utils : Loading default config.
Traceback (most recent call last):
  File "/nix/store/zn8cpqzrm33mm3j7lxc1zrkjy59ygj93-python3.12-pydantic-2.11.1/lib/python3.12/site-packages/pydantic/v1/env_settings.py", line 330, in read_env_file
    from dotenv import dotenv_values
ModuleNotFoundError: No module named 'dotenv'

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/qlqg1qwyfj011b25xqgrxyc858dlanfy-vectorcode-0.6.7/bin/.vectorcode-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/qlqg1qwyfj011b25xqgrxyc858dlanfy-vectorcode-0.6.7/lib/python3.12/site-packages/vectorcode/main.py", line 126, in main
    return asyncio.run(async_main())
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/asyncio/runners.py", line 195, in run
    return runner.run(main)
           ^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/asyncio/base_events.py", line 691, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File "/nix/store/qlqg1qwyfj011b25xqgrxyc858dlanfy-vectorcode-0.6.7/lib/python3.12/site-packages/vectorcode/main.py", line 51, in async_main
    from vectorcode.subcommands import init
  File "/nix/store/qlqg1qwyfj011b25xqgrxyc858dlanfy-vectorcode-0.6.7/lib/python3.12/site-packages/vectorcode/subcommands/__init__.py", line 3, in <module>
    from vectorcode.subcommands.clean import clean
  File "/nix/store/qlqg1qwyfj011b25xqgrxyc858dlanfy-vectorcode-0.6.7/lib/python3.12/site-packages/vectorcode/subcommands/clean.py", line 4, in <module>
    from chromadb.api import AsyncClientAPI
  File "/nix/store/pa3zpzzwasdz8gl4cva0w0lxkkdwlqbc-python3.12-chromadb-0.5.20/lib/python3.12/site-packages/chromadb/__init__.py", line 3, in <module>
    from chromadb.api.client import Client as ClientCreator
  File "/nix/store/pa3zpzzwasdz8gl4cva0w0lxkkdwlqbc-python3.12-chromadb-0.5.20/lib/python3.12/site-packages/chromadb/api/client.py", line 8, in <module>
    from chromadb.api.shared_system_client import SharedSystemClient
  File "/nix/store/pa3zpzzwasdz8gl4cva0w0lxkkdwlqbc-python3.12-chromadb-0.5.20/lib/python3.12/site-packages/chromadb/api/shared_system_client.py", line 10, in <module>
    class SharedSystemClient:
  File "/nix/store/pa3zpzzwasdz8gl4cva0w0lxkkdwlqbc-python3.12-chromadb-0.5.20/lib/python3.12/site-packages/chromadb/api/shared_system_client.py", line 16, in SharedSystemClient
    settings: Settings = Settings(),
                         ^^^^^^^^^^
  File "/nix/store/zn8cpqzrm33mm3j7lxc1zrkjy59ygj93-python3.12-pydantic-2.11.1/lib/python3.12/site-packages/pydantic/v1/env_settings.py", line 41, in __init__
    **__pydantic_self__._build_values(
      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zn8cpqzrm33mm3j7lxc1zrkjy59ygj93-python3.12-pydantic-2.11.1/lib/python3.12/site-packages/pydantic/v1/env_settings.py", line 76, in _build_values
    return deep_update(*reversed([source(self) for source in sources]))
                                  ^^^^^^^^^^^^
  File "/nix/store/zn8cpqzrm33mm3j7lxc1zrkjy59ygj93-python3.12-pydantic-2.11.1/lib/python3.12/site-packages/pydantic/v1/env_settings.py", line 177, in __call__
    dotenv_vars = self._read_env_files(settings.__config__.case_sensitive)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zn8cpqzrm33mm3j7lxc1zrkjy59ygj93-python3.12-pydantic-2.11.1/lib/python3.12/site-packages/pydantic/v1/env_settings.py", line 226, in _read_env_files
    read_env_file(env_path, encoding=self.env_file_encoding, case_sensitive=case_sensitive)
  File "/nix/store/zn8cpqzrm33mm3j7lxc1zrkjy59ygj93-python3.12-pydantic-2.11.1/lib/python3.12/site-packages/pydantic/v1/env_settings.py", line 332, in read_env_file
    raise ImportError('python-dotenv is not installed, run `pip install pydantic[dotenv]`') from e
ImportError: python-dotenv is not installed, run `pip install pydantic[dotenv]`
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen1, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`

### Notify maintainers

@GaetanLepage

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412043
