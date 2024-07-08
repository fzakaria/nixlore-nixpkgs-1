From: "mvillafuertem" <mvillafuertem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: pin python311
Date: Mon, 08 Jul 2024 14:23:00 +0000
Message-ID: <325207.c2214219969@nixpkgs.nixlore.dev>
In-Reply-To: <325207@nixpkgs.nixlore.dev>
References: <325207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325207#issuecomment-2214219969
X-GitHub-Login: mvillafuertem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to use this change, but when I update `nix flake update` I don't get the latest changes.... any idea how to get the latest changes from the master branch?
```shell

nix flake update

• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/3281bec7174f679eabf584591e75979a258d8c40?narHash=sha256-bBz4/T/zBzv9Xi5XUlFDeosmSNppLaCQTizMKSksAvk%3D' (2024-05-12)
  → 'github:nixos/nixpkgs/ab82a9612aa45284d4adf69ee81871a389669a9e?narHash=sha256-5r0pInVo5d6Enti0YwUSQK4TebITypB42bWy5su3MrQ%3D' (2024-07-07)

```
```shell

nix-channel --list

nixpkgs https://nixos.org/channels/nixpkgs-unstable

```
```shell

error: builder for '/nix/store/9jl3s028w0ck5s7lzx2y4llgq5yphaa3-awscli2-2.17.5.drv' failed with exit code 1;
       last 10 log lines:
       >     from botocore.docs.service import ServiceDocumenter
       >   File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/botocore/docs/service.py", line 13, in <module>
       >     from botocore.docs.bcdoc.restdoc import DocumentStructure
       >   File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/botocore/docs/bcdoc/restdoc.py", line 15, in <module>
       >     from botocore.compat import OrderedDict
       >   File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/botocore/compat.py", line 36, in <module>
       >     from botocore.vendored.six.moves import http_client
       > ModuleNotFoundError: No module named 'botocore.vendored.six.moves'
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/9jl3s028w0ck5s7lzx2y4llgq5yphaa3-awscli2-2.17.5.drv'.
error: 1 dependencies of derivation '/nix/store/53mgs49ifkgx5kwx2xhqkwh9ywmychqb-bashrc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jiv6gywgw7k7iwhvp56rpv5kfzfc0z97-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6pqxvryafiqj4f7yx1qjvc3lf2xx8xzy-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ljh7xxikpd0al3j2xsxha166bvd93zif-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hr05x612az56ycjnww9xnh0sc5knsix1-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rzb42nvj20x4vhb3p8insva11ff0048l-darwin-system-24.11.20240707.ab82a96+darwin4.0f89b73.drv' failed to build

```
```shell
nix log /nix/store/9jl3s028w0ck5s7lzx2y4llgq5yphaa3-awscli2-2.17.5.drv

Creating a wheel...
* Getting build dependencies for wheel...
* Building wheel...
Traceback (most recent call last):
  File "/nix/store/j3xg6ln22ng7b3qcs1dpha12x1kyldzd-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 353, i>
    main()
  File "/nix/store/j3xg6ln22ng7b3qcs1dpha12x1kyldzd-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 335, i>
    json_out['return_val'] = hook(**hook_input['kwargs'])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/j3xg6ln22ng7b3qcs1dpha12x1kyldzd-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 251, i>
    return _build_backend().build_wheel(wheel_directory, config_settings,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/backends/pep517.py", line 64, in build_wheel
    _inject_wheel_extras(os.path.join(wheel_directory, whl_filename))
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/backends/pep517.py", line 189, in _inject_wheel_extras
    _build_and_inject_ac_index(BUILD_DIR, extracted_wheel_dir)
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/backends/pep517.py", line 217, in _build_and_inject_ac_index
    ac_index_build_name = _build_ac_index(build_dir)
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/backends/pep517.py", line 228, in _build_ac_index
    from awscli.autocomplete.generator import generate_index
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/autocomplete/generator.py", line 17, in <module>
    from awscli.autocomplete.serverside.indexer import APICallIndexer
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/autocomplete/serverside/indexer.py", line 18, in <module>
    import awscli.clidriver
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/clidriver.py", line 22, in <module>
    import botocore.session
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/botocore/session.py", line 27, in <module>
    import botocore.client
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/botocore/client.py", line 16, in <module>
    from botocore import UNSIGNED, waiter, xform_name
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/botocore/waiter.py", line 17, in <module>
    from botocore.docs.docstring import WaiterDocstring
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/botocore/docs/__init__.py", line 15, in <module>
    from botocore.docs.service import ServiceDocumenter
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/botocore/docs/service.py", line 13, in <module>
    from botocore.docs.bcdoc.restdoc import DocumentStructure
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/botocore/docs/bcdoc/restdoc.py", line 15, in <module>
    from botocore.compat import OrderedDict
  File "/private/tmp/nix-build-awscli2-2.17.5.drv-0/source/awscli/botocore/compat.py", line 36, in <module>
    from botocore.vendored.six.moves import http_client
ModuleNotFoundError: No module named 'botocore.vendored.six.moves'
```
