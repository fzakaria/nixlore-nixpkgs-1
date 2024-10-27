From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.pkgs.pulumi segmentation fault
Date: Sun, 27 Oct 2024 21:15:22 +0000
Message-ID: <351751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351751
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
nix build nixpkgs/abeee0450f52a0d8146229af3d0d3642ee612c54#python3.pkgs.pulumi
```
### Build log
```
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8ivlsqblr4r2z3317r7lscxvbp9hbmmv-pulumi
source root is pulumi/sdk/python/lib
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file pulumi/sdk/python/lib/test_with_mocks/test_testing_with_mocks.py
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation python3.12-pulumi-3.122.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'setup.py')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/pulumi
copying pulumi/errors.py -> build/lib/pulumi
copying pulumi/invoke.py -> build/lib/pulumi
copying pulumi/resource.py -> build/lib/pulumi
copying pulumi/output.py -> build/lib/pulumi
copying pulumi/log.py -> build/lib/pulumi
copying pulumi/config.py -> build/lib/pulumi
copying pulumi/metadata.py -> build/lib/pulumi
copying pulumi/_utils.py -> build/lib/pulumi
copying pulumi/urn.py -> build/lib/pulumi
copying pulumi/stack_reference.py -> build/lib/pulumi
copying pulumi/asset.py -> build/lib/pulumi
copying pulumi/_types.py -> build/lib/pulumi
copying pulumi/__init__.py -> build/lib/pulumi
creating build/lib/pulumi/dynamic
copying pulumi/dynamic/dynamic.py -> build/lib/pulumi/dynamic
copying pulumi/dynamic/__main__.py -> build/lib/pulumi/dynamic
copying pulumi/dynamic/__init__.py -> build/lib/pulumi/dynamic
creating build/lib/pulumi/provider
copying pulumi/provider/provider.py -> build/lib/pulumi/provider
copying pulumi/provider/server.py -> build/lib/pulumi/provider
copying pulumi/provider/__init__.py -> build/lib/pulumi/provider
creating build/lib/pulumi/policy
copying pulumi/policy/__main__.py -> build/lib/pulumi/policy
copying pulumi/policy/__init__.py -> build/lib/pulumi/policy
creating build/lib/pulumi/runtime
copying pulumi/runtime/invoke.py -> build/lib/pulumi/runtime
copying pulumi/runtime/resource.py -> build/lib/pulumi/runtime
copying pulumi/runtime/config.py -> build/lib/pulumi/runtime
copying pulumi/runtime/resource_cycle_breaker.py -> build/lib/pulumi/runtime
copying pulumi/runtime/_json.py -> build/lib/pulumi/runtime
copying pulumi/runtime/rpc_manager.py -> build/lib/pulumi/runtime
copying pulumi/runtime/mocks.py -> build/lib/pulumi/runtime
copying pulumi/runtime/sync_await.py -> build/lib/pulumi/runtime
copying pulumi/runtime/settings.py -> build/lib/pulumi/runtime
copying pulumi/runtime/rpc.py -> build/lib/pulumi/runtime
copying pulumi/runtime/stack.py -> build/lib/pulumi/runtime
copying pulumi/runtime/known_types.py -> build/lib/pulumi/runtime
copying pulumi/runtime/__init__.py -> build/lib/pulumi/runtime
creating build/lib/pulumi/automation
copying pulumi/automation/_output.py -> build/lib/pulumi/automation
copying pulumi/automation/errors.py -> build/lib/pulumi/automation
copying pulumi/automation/_stack_settings.py -> build/lib/pulumi/automation
copying pulumi/automation/_stack.py -> build/lib/pulumi/automation
copying pulumi/automation/_remote_workspace.py -> build/lib/pulumi/automation
copying pulumi/automation/_workspace.py -> build/lib/pulumi/automation
copying pulumi/automation/_server.py -> build/lib/pulumi/automation
copying pulumi/automation/_representable.py -> build/lib/pulumi/automation
copying pulumi/automation/_remote_stack.py -> build/lib/pulumi/automation
copying pulumi/automation/_cmd.py -> build/lib/pulumi/automation
copying pulumi/automation/events.py -> build/lib/pulumi/automation
copying pulumi/automation/_tag.py -> build/lib/pulumi/automation
copying pulumi/automation/_config.py -> build/lib/pulumi/automation
copying pulumi/automation/_local_workspace.py -> build/lib/pulumi/automation
copying pulumi/automation/_minimum_version.py -> build/lib/pulumi/automation
copying pulumi/automation/__init__.py -> build/lib/pulumi/automation
copying pulumi/automation/_project_settings.py -> build/lib/pulumi/automation
creating build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/language_pb2.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/language_pb2_grpc.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/source_pb2.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/plugin_pb2_grpc.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/provider_pb2_grpc.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/analyzer_pb2_grpc.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/errors_pb2.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/converter_pb2.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/source_pb2_grpc.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/plugin_pb2.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/alias_pb2_grpc.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/resource_pb2.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/analyzer_pb2.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/converter_pb2_grpc.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/errors_pb2_grpc.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/engine_pb2_grpc.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/provider_pb2.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/engine_pb2.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/resource_pb2_grpc.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/alias_pb2.py -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/__init__.py -> build/lib/pulumi/runtime/proto
creating build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/mapper_pb2_grpc.py -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/loader_pb2.py -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/hcl_pb2_grpc.py -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/mapper_pb2.py -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/loader_pb2_grpc.py -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/hcl_pb2.py -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/__init__.py -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/py.typed -> build/lib/pulumi
copying pulumi/runtime/proto/engine_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/analyzer_pb2.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/source_pb2.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/converter_pb2.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/provider_pb2.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/alias_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/analyzer_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/engine_pb2.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/plugin_pb2.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/language_pb2.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/provider_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/resource_pb2.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/converter_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/alias_pb2.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/errors_pb2.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/resource_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/source_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/errors_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/plugin_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/language_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto
copying pulumi/runtime/proto/codegen/loader_pb2.pyi -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/loader_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/hcl_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/mapper_pb2_grpc.pyi -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/mapper_pb2.pyi -> build/lib/pulumi/runtime/proto/codegen
copying pulumi/runtime/proto/codegen/hcl_pb2.pyi -> build/lib/pulumi/runtime/proto/codegen
/nix/store/l6vlavpj6wzcihb1qmrh1xh8wh22cmfb-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/pulumi
creating build/bdist.linux-x86_64/wheel/pulumi/dynamic
copying build/lib/pulumi/dynamic/dynamic.py -> build/bdist.linux-x86_64/wheel/pulumi/dynamic
copying build/lib/pulumi/dynamic/__main__.py -> build/bdist.linux-x86_64/wheel/pulumi/dynamic
copying build/lib/pulumi/dynamic/__init__.py -> build/bdist.linux-x86_64/wheel/pulumi/dynamic
copying build/lib/pulumi/errors.py -> build/bdist.linux-x86_64/wheel/pulumi
copying build/lib/pulumi/invoke.py -> build/bdist.linux-x86_64/wheel/pulumi
copying build/lib/pulumi/resource.py -> build/bdist.linux-x86_64/wheel/pulumi
copying build/lib/pulumi/output.py -> build/bdist.linux-x86_64/wheel/pulumi
copying build/lib/pulumi/log.py -> build/bdist.linux-x86_64/wheel/pulumi
copying build/lib/pulumi/config.py -> build/bdist.linux-x86_64/wheel/pulumi
creating build/bdist.linux-x86_64/wheel/pulumi/provider
copying build/lib/pulumi/provider/provider.py -> build/bdist.linux-x86_64/wheel/pulumi/provider
copying build/lib/pulumi/provider/server.py -> build/bdist.linux-x86_64/wheel/pulumi/provider
copying build/lib/pulumi/provider/__init__.py -> build/bdist.linux-x86_64/wheel/pulumi/provider
copying build/lib/pulumi/metadata.py -> build/bdist.linux-x86_64/wheel/pulumi
creating build/bdist.linux-x86_64/wheel/pulumi/policy
copying build/lib/pulumi/policy/__main__.py -> build/bdist.linux-x86_64/wheel/pulumi/policy
copying build/lib/pulumi/policy/__init__.py -> build/bdist.linux-x86_64/wheel/pulumi/policy
creating build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/invoke.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/resource.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
creating build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/language_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/engine_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/analyzer_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/source_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/converter_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/language_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/provider_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/source_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/alias_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/plugin_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/provider_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/analyzer_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/engine_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/analyzer_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/errors_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/converter_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/plugin_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/language_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/source_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/provider_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/plugin_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/resource_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/alias_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/converter_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/resource_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/alias_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/errors_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/analyzer_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/converter_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/resource_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/errors_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/source_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/engine_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/provider_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/errors_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/plugin_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/engine_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/resource_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
creating build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/loader_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/mapper_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/loader_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/loader_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/hcl_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/mapper_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/hcl_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/mapper_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/loader_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/mapper_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/hcl_pb2.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/hcl_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/codegen/__init__.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto/codegen
copying build/lib/pulumi/runtime/proto/alias_pb2.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/__init__.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/proto/language_pb2_grpc.pyi -> build/bdist.linux-x86_64/wheel/pulumi/runtime/proto
copying build/lib/pulumi/runtime/config.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/resource_cycle_breaker.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/_json.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/rpc_manager.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/mocks.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/sync_await.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/settings.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/rpc.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/stack.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/known_types.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/runtime/__init__.py -> build/bdist.linux-x86_64/wheel/pulumi/runtime
copying build/lib/pulumi/_utils.py -> build/bdist.linux-x86_64/wheel/pulumi
copying build/lib/pulumi/py.typed -> build/bdist.linux-x86_64/wheel/pulumi
copying build/lib/pulumi/urn.py -> build/bdist.linux-x86_64/wheel/pulumi
copying build/lib/pulumi/stack_reference.py -> build/bdist.linux-x86_64/wheel/pulumi
copying build/lib/pulumi/asset.py -> build/bdist.linux-x86_64/wheel/pulumi
copying build/lib/pulumi/_types.py -> build/bdist.linux-x86_64/wheel/pulumi
creating build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_output.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/errors.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_stack_settings.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_stack.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_remote_workspace.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_workspace.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_server.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_representable.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_remote_stack.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_cmd.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/events.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_tag.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_config.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_local_workspace.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_minimum_version.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/__init__.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/automation/_project_settings.py -> build/bdist.linux-x86_64/wheel/pulumi/automation
copying build/lib/pulumi/__init__.py -> build/bdist.linux-x86_64/wheel/pulumi
running install_egg_info
running egg_info
creating pulumi.egg-info
writing pulumi.egg-info/PKG-INFO
writing dependency_links to pulumi.egg-info/dependency_links.txt
writing requirements to pulumi.egg-info/requires.txt
writing top-level names to pulumi.egg-info/top_level.txt
writing manifest file 'pulumi.egg-info/SOURCES.txt'
reading manifest file 'pulumi.egg-info/SOURCES.txt'
writing manifest file 'pulumi.egg-info/SOURCES.txt'
Copying pulumi.egg-info to build/bdist.linux-x86_64/wheel/pulumi-3.122.0-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/pulumi-3.122.0.dist-info/WHEEL
creating 'dist/pulumi-3.122.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pulumi/__init__.py'
adding 'pulumi/_types.py'
adding 'pulumi/_utils.py'
adding 'pulumi/asset.py'
adding 'pulumi/config.py'
adding 'pulumi/errors.py'
adding 'pulumi/invoke.py'
adding 'pulumi/log.py'
adding 'pulumi/metadata.py'
adding 'pulumi/output.py'
adding 'pulumi/py.typed'
adding 'pulumi/resource.py'
adding 'pulumi/stack_reference.py'
adding 'pulumi/urn.py'
adding 'pulumi/automation/__init__.py'
adding 'pulumi/automation/_cmd.py'
adding 'pulumi/automation/_config.py'
adding 'pulumi/automation/_local_workspace.py'
adding 'pulumi/automation/_minimum_version.py'
adding 'pulumi/automation/_output.py'
adding 'pulumi/automation/_project_settings.py'
adding 'pulumi/automation/_remote_stack.py'
adding 'pulumi/automation/_remote_workspace.py'
adding 'pulumi/automation/_representable.py'
adding 'pulumi/automation/_server.py'
adding 'pulumi/automation/_stack.py'
adding 'pulumi/automation/_stack_settings.py'
adding 'pulumi/automation/_tag.py'
adding 'pulumi/automation/_workspace.py'
adding 'pulumi/automation/errors.py'
adding 'pulumi/automation/events.py'
adding 'pulumi/dynamic/__init__.py'
adding 'pulumi/dynamic/__main__.py'
adding 'pulumi/dynamic/dynamic.py'
adding 'pulumi/policy/__init__.py'
adding 'pulumi/policy/__main__.py'
adding 'pulumi/provider/__init__.py'
adding 'pulumi/provider/provider.py'
adding 'pulumi/provider/server.py'
adding 'pulumi/runtime/__init__.py'
adding 'pulumi/runtime/_json.py'
adding 'pulumi/runtime/config.py'
adding 'pulumi/runtime/invoke.py'
adding 'pulumi/runtime/known_types.py'
adding 'pulumi/runtime/mocks.py'
adding 'pulumi/runtime/resource.py'
adding 'pulumi/runtime/resource_cycle_breaker.py'
adding 'pulumi/runtime/rpc.py'
adding 'pulumi/runtime/rpc_manager.py'
adding 'pulumi/runtime/settings.py'
adding 'pulumi/runtime/stack.py'
adding 'pulumi/runtime/sync_await.py'
adding 'pulumi/runtime/proto/__init__.py'
adding 'pulumi/runtime/proto/alias_pb2.py'
adding 'pulumi/runtime/proto/alias_pb2.pyi'
adding 'pulumi/runtime/proto/alias_pb2_grpc.py'
adding 'pulumi/runtime/proto/alias_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/analyzer_pb2.py'
adding 'pulumi/runtime/proto/analyzer_pb2.pyi'
adding 'pulumi/runtime/proto/analyzer_pb2_grpc.py'
adding 'pulumi/runtime/proto/analyzer_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/converter_pb2.py'
adding 'pulumi/runtime/proto/converter_pb2.pyi'
adding 'pulumi/runtime/proto/converter_pb2_grpc.py'
adding 'pulumi/runtime/proto/converter_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/engine_pb2.py'
adding 'pulumi/runtime/proto/engine_pb2.pyi'
adding 'pulumi/runtime/proto/engine_pb2_grpc.py'
adding 'pulumi/runtime/proto/engine_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/errors_pb2.py'
adding 'pulumi/runtime/proto/errors_pb2.pyi'
adding 'pulumi/runtime/proto/errors_pb2_grpc.py'
adding 'pulumi/runtime/proto/errors_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/language_pb2.py'
adding 'pulumi/runtime/proto/language_pb2.pyi'
adding 'pulumi/runtime/proto/language_pb2_grpc.py'
adding 'pulumi/runtime/proto/language_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/plugin_pb2.py'
adding 'pulumi/runtime/proto/plugin_pb2.pyi'
adding 'pulumi/runtime/proto/plugin_pb2_grpc.py'
adding 'pulumi/runtime/proto/plugin_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/provider_pb2.py'
adding 'pulumi/runtime/proto/provider_pb2.pyi'
adding 'pulumi/runtime/proto/provider_pb2_grpc.py'
adding 'pulumi/runtime/proto/provider_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/resource_pb2.py'
adding 'pulumi/runtime/proto/resource_pb2.pyi'
adding 'pulumi/runtime/proto/resource_pb2_grpc.py'
adding 'pulumi/runtime/proto/resource_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/source_pb2.py'
adding 'pulumi/runtime/proto/source_pb2.pyi'
adding 'pulumi/runtime/proto/source_pb2_grpc.py'
adding 'pulumi/runtime/proto/source_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/codegen/__init__.py'
adding 'pulumi/runtime/proto/codegen/hcl_pb2.py'
adding 'pulumi/runtime/proto/codegen/hcl_pb2.pyi'
adding 'pulumi/runtime/proto/codegen/hcl_pb2_grpc.py'
adding 'pulumi/runtime/proto/codegen/hcl_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/codegen/loader_pb2.py'
adding 'pulumi/runtime/proto/codegen/loader_pb2.pyi'
adding 'pulumi/runtime/proto/codegen/loader_pb2_grpc.py'
adding 'pulumi/runtime/proto/codegen/loader_pb2_grpc.pyi'
adding 'pulumi/runtime/proto/codegen/mapper_pb2.py'
adding 'pulumi/runtime/proto/codegen/mapper_pb2.pyi'
adding 'pulumi/runtime/proto/codegen/mapper_pb2_grpc.py'
adding 'pulumi/runtime/proto/codegen/mapper_pb2_grpc.pyi'
adding 'pulumi-3.122.0.dist-info/METADATA'
adding 'pulumi-3.122.0.dist-info/WHEEL'
adding 'pulumi-3.122.0.dist-info/top_level.txt'
adding 'pulumi-3.122.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed pulumi-3.122.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/s3q4m3mw4c2wgk2lh05msak38si8q7lc-python3.12-pulumi-3.122.0
checking for references to /build/ in /nix/store/s3q4m3mw4c2wgk2lh05msak38si8q7lc-python3.12-pulumi-3.122.0...
patching script interpreter paths in /nix/store/s3q4m3mw4c2wgk2lh05msak38si8q7lc-python3.12-pulumi-3.122.0
stripping (with command strip and flags -S -p) in  /nix/store/s3q4m3mw4c2wgk2lh05msak38si8q7lc-python3.12-pulumi-3.122.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/wgwfzcwr6in9zlc6xf2jccj82sc5g3h0-python3.12-pulumi-3.122.0-dist
checking for references to /build/ in /nix/store/wgwfzcwr6in9zlc6xf2jccj82sc5g3h0-python3.12-pulumi-3.122.0-dist...
patching script interpreter paths in /nix/store/wgwfzcwr6in9zlc6xf2jccj82sc5g3h0-python3.12-pulumi-3.122.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pulumi
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
[33mWARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.[0m[33m
[0m[1m============================= test session starts ==============================[0m
platform linux -- Python 3.12.6, pytest-8.3.2, pluggy-1.5.0
rootdir: /build/pulumi/sdk/python/lib
[1mcollecting ... [0m[1m
collecting 108 items                                                           [0m[1m
collecting 312 items                                                           [0m[1m
collected 402 items                                                            [0m

test/automation/test_errors.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                                     [  1%][0m
test/automation/test_isolation.py [33ms[0m[33ms[0m[33m                                     [  1%][0m
test/automation/test_local_workspace.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m  [  9%][0m
test/automation/test_remote_workspace.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 17%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                                       [ 21%][0m
test/langhost/aliases/test_aliases.py Fatal Python error: Segmentation fault

Current thread 0x00007fffda4006c0 (most recent call first):
  File "/build/pulumi/sdk/python/lib/pulumi/runtime/rpc.py", line 596 in deserialize_properties
  File "/build/pulumi/sdk/python/lib/test/langhost/util.py", line 94 in RegisterResource
  File "/nix/store/hvz1qy8kzykb5gph4w1934cxf5jaiaab-python3.12-grpcio-1.64.1/lib/python3.12/site-packages/grpc/_server.py", line 609 in _call_behavior
  File "/nix/store/hvz1qy8kzykb5gph4w1934cxf5jaiaab-python3.12-grpcio-1.64.1/lib/python3.12/site-packages/grpc/_server.py", line 792 in _unary_response_in_pool
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/concurrent/futures/thread.py", line 58 in run
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/concurrent/futures/thread.py", line 92 in _worker
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/threading.py", line 1012 in run
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/threading.py", line 1075 in _bootstrap_inner
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/threading.py", line 1032 in _bootstrap

Thread 0x00007fffdae006c0 (most recent call first):
  File "/nix/store/hvz1qy8kzykb5gph4w1934cxf5jaiaab-python3.12-grpcio-1.64.1/lib/python3.12/site-packages/grpc/_server.py", line 1329 in _serve
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/threading.py", line 1012 in run
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/threading.py", line 1075 in _bootstrap_inner
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/threading.py", line 1032 in _bootstrap

Thread 0x00007ffff7f8f740 (most recent call first):
  File "/nix/store/hvz1qy8kzykb5gph4w1934cxf5jaiaab-python3.12-grpcio-1.64.1/lib/python3.12/site-packages/grpc/_channel.py", line 1162 in _blocking
  File "/nix/store/hvz1qy8kzykb5gph4w1934cxf5jaiaab-python3.12-grpcio-1.64.1/lib/python3.12/site-packages/grpc/_channel.py", line 1178 in __call__
  File "/build/pulumi/sdk/python/lib/test/langhost/util.py", line 389 in _run_program
  File "/build/pulumi/sdk/python/lib/test/langhost/util.py", line 242 in run_test
  File "/build/pulumi/sdk/python/lib/test/langhost/aliases/test_aliases.py", line 20 in test_component_dependencies
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/unittest/case.py", line 589 in _callTestMethod
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/unittest/case.py", line 634 in run
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/unittest/case.py", line 690 in __call__
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/unittest.py", line 351 in runtest
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/runner.py", line 174 in pytest_runtest_call
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/runner.py", line 242 in <lambda>
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/runner.py", line 341 in from_call
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/runner.py", line 241 in call_and_report
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/runner.py", line 132 in runtestprotocol
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/runner.py", line 113 in pytest_runtest_protocol
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/z2lf0rqj6ymsrm1lpj0x1hb4xa6c66lm-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/jg57r8qzv6rxscyx1d9q027m1zcm5acq-python3.12-pytest-8.3.2/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: google._upb._message, grpc._cython.cygrpc, yaml._yaml (total: 3)
/nix/store/mgsbiqvc78f9ckvramzs9b4z4li0n4v9-pytest-check-hook/nix-support/setup-hook: line 53:   413 Segmentation fault      (core dumped) /nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/bin/python3.12 -m pytest test/
```
### Additional context

I tried to bisect this, but I kept running into commits that required rebuilding a lot of the world.

I'm suspicious of this gprc upgrade: https://github.com/NixOS/nixpkgs/commit/41cab8fa0a4b0878a734716281d0cb4bcb978ee3.

The latest working commit I've found is https://github.com/NixOS/nixpkgs/commit/ef83d631b1541a31a218fe77611c240fc0476fcf.

### Notify maintainers

@teto

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/f7wyi2chq4nynfglmyhn7n5pivhxsdkn-6n3g75vfzmgphrw5lq065v9mbankzhbq-nixpkgs-patched`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351751
