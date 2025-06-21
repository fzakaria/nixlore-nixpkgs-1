From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-tpm2-pytss-2.3.0
Date: Sat, 21 Jun 2025 07:39:43 +0000
Message-ID: <418654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418654
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

good question, i just wanted to update my system yesterday and also today and its not working.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/search?query=python3.13-tpm2-pytss-2.3.0

### Relevant log output
```console
nix log /nix/store/d0vdc2p153b3ysqc5qr7jrb0xmi2h3gj-python3.13-tpm2-pytss-2.3.0.drv:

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
unpacking source archive /nix/store/5kbqpmdq6gwb2pw66wq3nwlgy2jihldy-tpm2-pytss-2.3.0.tar.gz
source root is tpm2-pytss-2.3.0
setting SOURCE_DATE_EPOCH to timestamp 1719478662 of file "tpm2-pytss-2.3.0/setup.cfg"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/6gnm6ndfh4wjbw5g3q36ca5j2d0ri7dr-fapi-config.patch
patching file src/tpm2_pytss/FAPI.py
applying patch /nix/store/spjyh2mc7pmmd0cv7mr2dw29kkzh6s12-593.patch
patching file test/test_encoding.py
Hunk #1 succeeded at 1157 (offset 1 line).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2.3.0
Including all tracked files automatically
setup.py build flags: ''
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/__init__.py:92: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated.
!!

        ********************************************************************************
        Requirements should be satisfied by a PEP 517 installer.
        If you are using pip, you can try `pip install --use-pep517`.

        By 2025-Oct-31, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.
        ********************************************************************************

!!
  dist.fetch_build_eggs(dist.setup_requires)
adding path: /build/tpm2-pytss-2.3.0/scripts
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:27: SyntaxWarning: invalid escape sequence '\('
  s = re.sub("#define TSS2_RC_LAYER\(level\).*", "", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:28: SyntaxWarning: invalid escape sequence '\('
  s = re.sub("(#define.*)TSS2_RC_LAYER\(0xff\)", "\g<1>0xff0000", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:28: SyntaxWarning: invalid escape sequence '\g'
  s = re.sub("(#define.*)TSS2_RC_LAYER\(0xff\)", "\g<1>0xff0000", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:31: SyntaxWarning: invalid escape sequence '\*'
  s = re.sub("/\*.*?\*/", "", s, flags=re.MULTILINE)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:34: SyntaxWarning: invalid escape sequence '\('
  s = re.sub("(#define [A-Za-z0-9_]+) +\(\(.*?\) \(.*?\)\)", "\g<1>...", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:34: SyntaxWarning: invalid escape sequence '\g'
  s = re.sub("(#define [A-Za-z0-9_]+) +\(\(.*?\) \(.*?\)\)", "\g<1>...", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:35: SyntaxWarning: invalid escape sequence '\('
  s = re.sub("(#define [A-Za-z0-9_]+) +\(\(\(.*?\) .*\)", "\g<1>...", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:35: SyntaxWarning: invalid escape sequence '\g'
  s = re.sub("(#define [A-Za-z0-9_]+) +\(\(\(.*?\) .*\)", "\g<1>...", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:36: SyntaxWarning: invalid escape sequence '\('
  s = re.sub("(#define [A-Za-z0-9_]+) +\(\(.*?\).*?\) ", "\g<1>...", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:36: SyntaxWarning: invalid escape sequence '\g'
  s = re.sub("(#define [A-Za-z0-9_]+) +\(\(.*?\).*?\) ", "\g<1>...", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:38: SyntaxWarning: invalid escape sequence '\)'
  "(#define [A-Za-z0-9_]+) .*\n.*?.*\)\)", "\g<1>...", s, flags=re.MULTILINE
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:38: SyntaxWarning: invalid escape sequence '\g'
  "(#define [A-Za-z0-9_]+) .*\n.*?.*\)\)", "\g<1>...", s, flags=re.MULTILINE
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:40: SyntaxWarning: invalid escape sequence '\g'
  s = re.sub("(#define [A-Za-z0-9_]+) .*", "\g<1>...", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:43: SyntaxWarning: invalid escape sequence '\['
  s = re.sub("\[.+?\]", "[...]", s)
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:78: SyntaxWarning: invalid escape sequence '\)'
  "#define TPM2_MAX_TAGGED_POLICIES.*\n.*TPMS_TAGGED_POLICY\)\)",
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:271: SyntaxWarning: invalid escape sequence '\s'
  "TSS2_RC\s+Tss2_MU_BYTE_Marshal\(.+?\);", s, re.DOTALL | re.MULTILINE
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:275: SyntaxWarning: invalid escape sequence '\s'
  "TSS2_RC\s+Tss2_MU_BYTE_Marshal\(.+?\);", "", s, 1, re.DOTALL | re.MULTILINE
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:279: SyntaxWarning: invalid escape sequence '\s'
  "TSS2_RC\s+Tss2_MU_BYTE_Unmarshal\(.+?\);", s, re.DOTALL | re.MULTILINE
/build/tpm2-pytss-2.3.0/scripts/prepare_headers.py:283: SyntaxWarning: invalid escape sequence '\s'
  "TSS2_RC\s+Tss2_MU_BYTE_Unmarshal\(.+?\);",
running bdist_wheel
running build
running build_py
creating build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/cryptography.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/encoding.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/TCTILdr.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/FAPI.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/TCTISPIHelper.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/ESAPI.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/fapi_info.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/__init__.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/TSS2_Exception.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/TCTI.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/constants.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/tsskey.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/types.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/utils.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
copying src/tpm2_pytss/policy.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss
creating build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal
copying src/tpm2_pytss/internal/crypto.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal
copying src/tpm2_pytss/internal/templates.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal
copying src/tpm2_pytss/internal/__init__.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal
copying src/tpm2_pytss/internal/utils.py -> build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal
running build_ext
generating cffi module 'build/temp.linux-x86_64-cpython-313/tpm2_pytss._libtpm2_pytss.c'
creating build/temp.linux-x86_64-cpython-313
building 'tpm2_pytss._libtpm2_pytss' extension
creating build/temp.linux-x86_64-cpython-313/build/temp.linux-x86_64-cpython-313
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/s1mbjq3vglma0l0snvv1cva7mrvyx3k5-libxcrypt-4.4.38/include -fPIC -I/nix/store/alrvnk977839yxzrhzd0wrhkl7lhl1h9-tpm2-tss-4.1.3-dev/include -I/nix/store/alrvnk977839yxzrhzd0wrhkl7lhl1h9-tpm2-tss-4.1.3-dev/include/tss2 -I/nix/store/alrvnk977839yxzrhzd0wrhkl7lhl1h9-tpm2-tss-4.1.3-dev/include -I/nix/store/a>
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41-lib/lib -L/nix/store/s1mbjq3vglma0l0snvv1cva7mrvyx3k5-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeee>
generated _type_map with 62 mappings in build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal/type_mapping.py and src/tpm2_pytss/internal/type_mapping.py
generated _element_type_map with 5 mappings
generated _versions with 4 versions
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:90: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        By 2025-Oct-31, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/cryptography.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/encoding.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/TCTILdr.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/FAPI.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/TCTISPIHelper.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/ESAPI.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
creating build/bdist.linux-x86_64/wheel/tpm2_pytss/internal
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal/versions.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss/internal
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal/crypto.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss/internal
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal/templates.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss/internal
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal/__init__.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss/internal
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal/type_mapping.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss/internal
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/internal/utils.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss/internal
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/fapi_info.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/__init__.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/TSS2_Exception.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/_libtpm2_pytss.abi3.so -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/TCTI.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/constants.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/tsskey.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/types.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/utils.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
copying build/lib.linux-x86_64-cpython-313/tpm2_pytss/policy.py -> build/bdist.linux-x86_64/wheel/./tpm2_pytss
running install_egg_info
running egg_info
writing src/tpm2_pytss.egg-info/PKG-INFO
writing dependency_links to src/tpm2_pytss.egg-info/dependency_links.txt
writing requirements to src/tpm2_pytss.egg-info/requires.txt
writing top-level names to src/tpm2_pytss.egg-info/top_level.txt
reading manifest file 'src/tpm2_pytss.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'src/tpm2_pytss/version'
warning: no files found matching 'src/tpm2_pytss/config.json'
warning: no files found matching '*' under directory 'src/tpm2_pytss/swig'
warning: no files found matching '*' under directory 'tests'
warning: no files found matching '*' under directory 'examples'
warning: no previously-included files found matching 'src/tpm2_pytss/internal/type_mapping.py'
adding license file 'LICENSE'
writing manifest file 'src/tpm2_pytss.egg-info/SOURCES.txt'
Copying src/tpm2_pytss.egg-info to build/bdist.linux-x86_64/wheel/./tpm2_pytss-2.3.0-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/tpm2_pytss-2.3.0.dist-info/WHEEL
creating 'dist/tpm2_pytss-2.3.0-cp313-cp313-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'tpm2_pytss/ESAPI.py'
adding 'tpm2_pytss/FAPI.py'
adding 'tpm2_pytss/TCTI.py'
adding 'tpm2_pytss/TCTILdr.py'
adding 'tpm2_pytss/TCTISPIHelper.py'
adding 'tpm2_pytss/TSS2_Exception.py'
adding 'tpm2_pytss/__init__.py'
adding 'tpm2_pytss/_libtpm2_pytss.abi3.so'
adding 'tpm2_pytss/constants.py'
adding 'tpm2_pytss/cryptography.py'
adding 'tpm2_pytss/encoding.py'
adding 'tpm2_pytss/fapi_info.py'
adding 'tpm2_pytss/policy.py'
adding 'tpm2_pytss/tsskey.py'
adding 'tpm2_pytss/types.py'
adding 'tpm2_pytss/utils.py'
adding 'tpm2_pytss/internal/__init__.py'
adding 'tpm2_pytss/internal/crypto.py'
adding 'tpm2_pytss/internal/templates.py'
adding 'tpm2_pytss/internal/type_mapping.py'
adding 'tpm2_pytss/internal/utils.py'
adding 'tpm2_pytss/internal/versions.py'
adding 'tpm2_pytss-2.3.0.dist-info/licenses/LICENSE'
adding 'tpm2_pytss-2.3.0.dist-info/METADATA'
adding 'tpm2_pytss-2.3.0.dist-info/WHEEL'
adding 'tpm2_pytss-2.3.0.dist-info/top_level.txt'
adding 'tpm2_pytss-2.3.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
buildPhase completed in 37 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed tpm2_pytss-2.3.0-cp313-cp313-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/g74kx6svcm17anwwhhyq666c4m5zcbvs-python3.13-tpm2-pytss-2.3.0
shrinking /nix/store/g74kx6svcm17anwwhhyq666c4m5zcbvs-python3.13-tpm2-pytss-2.3.0/lib/python3.13/site-packages/tpm2_pytss/_libtpm2_pytss.abi3.so
checking for references to /build/ in /nix/store/g74kx6svcm17anwwhhyq666c4m5zcbvs-python3.13-tpm2-pytss-2.3.0...
patching script interpreter paths in /nix/store/g74kx6svcm17anwwhhyq666c4m5zcbvs-python3.13-tpm2-pytss-2.3.0
stripping (with command strip and flags -S -p) in  /nix/store/g74kx6svcm17anwwhhyq666c4m5zcbvs-python3.13-tpm2-pytss-2.3.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/d24q81fg7c9rg32w0hnb7l2h52b6c7sq-python3.13-tpm2-pytss-2.3.0-dist
checking for references to /build/ in /nix/store/d24q81fg7c9rg32w0hnb7l2h52b6c7sq-python3.13-tpm2-pytss-2.3.0-dist...
patching script interpreter paths in /nix/store/d24q81fg7c9rg32w0hnb7l2h52b6c7sq-python3.13-tpm2-pytss-2.3.0-dist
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
Check whether the following modules can be imported: tpm2_pytss
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.4, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/tpm2-pytss-2.3.0
configfile: pyproject.toml
collecting ... ^Mcollecting 151 items                                                           ^Mcollected 611 items                                                            

test/test_crypto.py ................................................     [  7%]
test/test_cryptography.py FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF                [ 12%]
test/test_encoding.py .................................................. [ 21%]
......................                                                   [ 24%]
test/test_esapi.py .ss.................................................. [ 33%]
..s.................ss.s................................................ [ 45%]
..                                                                       [ 45%]
test/test_exception.py ......                                            [ 46%]
test/test_fapi.py ...................................................... [ 55%]
.................................................................        [ 65%]
test/test_import.py ...                                                  [ 66%]
test/test_internal.py .                                                  [ 66%]
test/test_policy.py ..............                                       [ 68%]
test/test_tcti.py s.s....s.....s..s...                                   [ 72%]
test/test_tcti_spi_helper.py ......                                      [ 73%]
test/test_tsskey.py .............                                        [ 75%]
test/test_types.py ..................................................... [ 83%]
........................................................................ [ 95%]
                                                                         [ 95%]
test/test_utils.py ...............ss.........                            [100%]

=================================== FAILURES ===================================
____________________ TestCryptography.test_cert_builder_ecc ____________________

self = <test.test_cryptography.TestCryptography testMethod=test_cert_builder_ecc>


    def test_cert_builder_ecc(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_template
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:472: TypeError
____________________ TestCryptography.test_cert_builder_rsa ____________________

self = <test.test_cryptography.TestCryptography testMethod=test_cert_builder_rsa>

    def test_cert_builder_rsa(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsa_template
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:434: TypeError
____________________ TestCryptography.test_csr_builder_ecc _____________________

self = <test.test_cryptography.TestCryptography testMethod=test_csr_builder_ecc>

    def test_csr_builder_ecc(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_template
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:496: TypeError
____________________ TestCryptography.test_csr_builder_rsa _____________________

self = <test.test_cryptography.TestCryptography testMethod=test_csr_builder_rsa>

    def test_csr_builder_rsa(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsa_template
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:458: TypeError
__________________ TestCryptography.test_ecc_different_curves __________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_different_curves>

    def test_ecc_different_curves(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_template
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:298: TypeError
______________________ TestCryptography.test_ecc_exchange ______________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_exchange>

    def test_ecc_exchange(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_template
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:240: TypeError
________________________ TestCryptography.test_ecc_key _________________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_key>

    def test_ecc_key(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_template
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:207: TypeError
____________________ TestCryptography.test_ecc_key_bad_type ____________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_key_bad_type>

    def test_ecc_key_bad_type(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsa_template
        )
        with self.assertRaises(ValueError) as e:
>           tpm_ecc_private_key(self.ectx, handle)
E           TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:222: TypeError
___________________ TestCryptography.test_ecc_key_restricted ___________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_key_restricted>

    def test_ecc_key_restricted(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public="ecc256"
        )
        with self.assertRaises(ValueError) as e:
>           tpm_ecc_private_key(self.ectx, handle)
E           TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:230: TypeError
_____________________ TestCryptography.test_ecc_no_decrypt _____________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_no_decrypt>

    def test_ecc_no_decrypt(self):
        ecc_no_decrypt = TPM2B_PUBLIC(ecc_template)
        ecc_no_decrypt.publicArea.objectAttributes ^= TPMA_OBJECT.DECRYPT
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_no_decrypt
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:282: TypeError
______________________ TestCryptography.test_ecc_no_sign _______________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_no_sign>

    def test_ecc_no_sign(self):
        ecc_no_sign = TPM2B_PUBLIC(ecc_template)
        ecc_no_sign.publicArea.objectAttributes ^= TPMA_OBJECT.SIGN_ENCRYPT
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_no_sign
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:316: TypeError
_____________________ TestCryptography.test_ecc_prehashed ______________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_prehashed>

    def test_ecc_prehashed(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_template
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:331: TypeError
________________________ TestCryptography.test_ecc_sign ________________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_sign>

    def test_ecc_sign(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_template
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:253: TypeError
__________________ TestCryptography.test_ecc_sign_with_scheme __________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_sign_with_scheme>

    def test_ecc_sign_with_scheme(self):
        ecc_ecdsa = TPM2B_PUBLIC(ecc_template)
        ecc_ecdsa.publicArea.parameters.eccDetail.scheme.scheme = TPM2_ALG.ECDSA
        ecc_ecdsa.publicArea.objectAttributes ^= TPMA_OBJECT.DECRYPT
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_ecdsa
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:268: TypeError
_________________ TestCryptography.test_ecc_unsupported_curve __________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_unsupported_curve>

    def test_ecc_unsupported_curve(self):
        ecc_brainpool = TPM2B_PUBLIC(ecc_template)
        ecc_brainpool.publicArea.parameters.eccDetail.curveID = TPM2_ECC.BN_P256
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_brainpool
        )
    
        with self.assertRaises(ValueError) as e:
>           tpm_ecc_private_key(self.ectx, handle)
E           TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:347: TypeError
_________________ TestCryptography.test_ecc_unsupported_scheme _________________

self = <test.test_cryptography.TestCryptography testMethod=test_ecc_unsupported_scheme>

    def test_ecc_unsupported_scheme(self):
        ecc_ecdaa = TPM2B_PUBLIC(ecc_template)
        ecc_ecdaa.publicArea.parameters.eccDetail.scheme.scheme = TPM2_ALG.ECDAA
        ecc_ecdaa.publicArea.objectAttributes ^= TPMA_OBJECT.DECRYPT
    
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_ecdaa
        )
>       privkey = tpm_ecc_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_ecc_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:358: TypeError
____________________ TestCryptography.test_rsa_decrypt_oaep ____________________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_decrypt_oaep>

    def test_rsa_decrypt_oaep(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsa_template
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:55: TypeError
__________________ TestCryptography.test_rsa_decrypt_pkcs1v15 __________________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_decrypt_pkcs1v15>

    def test_rsa_decrypt_pkcs1v15(self):
        rsaes = TPM2B_PUBLIC(rsa_template)
        rsaes.publicArea.parameters.rsaDetail.scheme.scheme = TPM2_ALG.RSAES
        rsaes.publicArea.objectAttributes ^= TPMA_OBJECT.SIGN_ENCRYPT
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsaes
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:71: TypeError
________________________ TestCryptography.test_rsa_key _________________________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_key>

    def test_rsa_key(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsa_template
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:42: TypeError
____________________ TestCryptography.test_rsa_key_bad_type ____________________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_key_bad_type>

    def test_rsa_key_bad_type(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=ecc_template
        )
        with self.assertRaises(ValueError) as e:
>           tpm_rsa_private_key(self.ectx, handle)
E           TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:85: TypeError
___________________ TestCryptography.test_rsa_key_restricted ___________________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_key_restricted>

    def test_rsa_key_restricted(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public="rsa2048"
        )
        with self.assertRaises(ValueError) as e:
>           tpm_rsa_private_key(self.ectx, handle)
E           TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:93: TypeError
_____________________ TestCryptography.test_rsa_no_decrypt _____________________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_no_decrypt>

    def test_rsa_no_decrypt(self):
        rsa_no_decrypt = TPM2B_PUBLIC(rsa_template)
        rsa_no_decrypt.publicArea.objectAttributes ^= TPMA_OBJECT.DECRYPT
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsa_no_decrypt
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:138: TypeError
______________________ TestCryptography.test_rsa_no_sign _______________________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_no_sign>

    def test_rsa_no_sign(self):
        rsa_no_sign = TPM2B_PUBLIC(rsa_template)
        rsa_no_sign.publicArea.objectAttributes ^= TPMA_OBJECT.SIGN_ENCRYPT
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsa_no_sign
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:154: TypeError
_____________________ TestCryptography.test_rsa_prehashed ______________________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_prehashed>

    def test_rsa_prehashed(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsa_template
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:169: TypeError
___________________ TestCryptography.test_rsa_sign_pkcs1v15 ____________________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_sign_pkcs1v15>

    def test_rsa_sign_pkcs1v15(self):
        rsassa = TPM2B_PUBLIC(rsa_template)
        rsassa.publicArea.parameters.rsaDetail.scheme.scheme = TPM2_ALG.RSASSA
        rsassa.publicArea.parameters.rsaDetail.scheme.details.anySig.hashAlg = (
            TPM2_ALG.SHA384
        )
        rsassa.publicArea.objectAttributes ^= TPMA_OBJECT.DECRYPT
    
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsassa
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:123: TypeError
______________________ TestCryptography.test_rsa_sign_pss ______________________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_sign_pss>

    def test_rsa_sign_pss(self):
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsa_template
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:103: TypeError
_____________ TestCryptography.test_rsa_unsupported_decrypt_scheme _____________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_unsupported_decrypt_scheme>

    def test_rsa_unsupported_decrypt_scheme(self):
        rsassa = TPM2B_PUBLIC(rsa_template)
        rsassa.publicArea.parameters.rsaDetail.scheme.scheme = TPM2_ALG.RSASSA
        rsassa.publicArea.objectAttributes ^= TPMA_OBJECT.DECRYPT
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsassa
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:197: TypeError
----------------------------- Captured stderr call -----------------------------
swtpm: Could not open TCP socket: Address already in use
swtpm: Could not open TCP socket: Address already in use
_______________ TestCryptography.test_rsa_unsupported_sig_scheme _______________

self = <test.test_cryptography.TestCryptography testMethod=test_rsa_unsupported_sig_scheme>

    def test_rsa_unsupported_sig_scheme(self):
        rsaes = TPM2B_PUBLIC(rsa_template)
        rsaes.publicArea.parameters.rsaDetail.scheme.scheme = TPM2_ALG.RSAES
        rsaes.publicArea.objectAttributes ^= TPMA_OBJECT.SIGN_ENCRYPT
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsaes
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:184: TypeError
_________________ TestCryptography.test_scheme_digest_mismatch _________________

self = <test.test_cryptography.TestCryptography testMethod=test_scheme_digest_mismatch>

    def test_scheme_digest_mismatch(self):
        rsassa = TPM2B_PUBLIC(rsa_template)
        rsassa.publicArea.parameters.rsaDetail.scheme.scheme = TPM2_ALG.RSASSA
        rsassa.publicArea.parameters.rsaDetail.scheme.details.anySig.hashAlg = (
            TPM2_ALG.SHA1
        )
        rsassa.publicArea.objectAttributes ^= TPMA_OBJECT.DECRYPT
    
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsassa
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:396: TypeError
______________ TestCryptography.test_scheme_digest_mismatch_oaep _______________

self = <test.test_cryptography.TestCryptography testMethod=test_scheme_digest_mismatch_oaep>

    def test_scheme_digest_mismatch_oaep(self):
        rsa_oaep = TPM2B_PUBLIC(rsa_template)
        rsa_oaep.publicArea.parameters.rsaDetail.scheme.scheme = TPM2_ALG.OAEP
        rsa_oaep.publicArea.parameters.rsaDetail.scheme.details.anySig.hashAlg = (
            TPM2_ALG.SHA256
        )
        rsa_oaep.publicArea.objectAttributes ^= TPMA_OBJECT.SIGN_ENCRYPT
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsa_oaep
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:417: TypeError
____________________ TestCryptography.test_scheme_mismatch _____________________

self = <test.test_cryptography.TestCryptography testMethod=test_scheme_mismatch>

    def test_scheme_mismatch(self):
        rsassa = TPM2B_PUBLIC(rsa_template)
        rsassa.publicArea.parameters.rsaDetail.scheme.scheme = TPM2_ALG.RSASSA
        rsassa.publicArea.objectAttributes ^= TPMA_OBJECT.DECRYPT
    
        handle, _, _, _, _ = self.ectx.create_primary(
            in_sensitive=None, in_public=rsassa
        )
>       privkey = tpm_rsa_private_key(self.ectx, handle)
E       TypeError: Can't instantiate abstract class tpm_rsa_private_key without an implementation for abstract method '__copy__'

test/test_cryptography.py:372: TypeError
=============================== warnings summary ===============================
test/test_encoding.py: 44 warnings
  /nix/store/g74kx6svcm17anwwhhyq666c4m5zcbvs-python3.13-tpm2-pytss-2.3.0/lib/python3.13/site-packages/tpm2_pytss/encoding.py:830: PendingDeprecationWarning: The tools_encdec class will be deprecated in the future, see https://github.com/tpm2-software/tpm2-pytss/issues/557
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_cryptography.py::TestCryptography::test_cert_builder_ecc - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_cert_builder_rsa - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_csr_builder_ecc - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_csr_builder_rsa - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_different_curves - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_exchange - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_key - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_key_bad_type - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_key_restricted - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_no_decrypt - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_no_sign - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_prehashed - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_sign - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_sign_with_scheme - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_unsupported_curve - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_ecc_unsupported_scheme - TypeError: Can't instantiate abstract class tpm_ecc_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_decrypt_oaep - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_decrypt_pkcs1v15 - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_key - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_key_bad_type - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_key_restricted - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_no_decrypt - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_no_sign - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_prehashed - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_sign_pkcs1v15 - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_sign_pss - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_unsupported_decrypt_scheme - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_rsa_unsupported_sig_scheme - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_scheme_digest_mismatch - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_scheme_digest_mismatch_oaep - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
FAILED test/test_cryptography.py::TestCryptography::test_scheme_mismatch - TypeError: Can't instantiate abstract class tpm_rsa_private_key without an ...
=========== 31 failed, 567 passed, 13 skipped, 44 warnings in 55.51s ===========
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/xyz00777/.config/nix/nix.conf:/nix/store/kvs3x1a3h4sv1r99dip9xb72sh455dga-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/c3fj0gznjvi97dwjzpv9d4j57qyf7h64-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/v5n8f3fixqyfx6kcrryw0lzgkgbqkjxq-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/xyz00777/.config/kdedefaults/nix/nix.conf:/nix/store/kvs3x1a3h4sv1r99dip9xb72sh455dga-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/c3fj0gznjvi97dwjzpv9d4j57qyf7h64-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/v5n8f3fixqyfx6kcrryw0lzgkgbqkjxq-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/xyz00777/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/xyz00777/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/xyz00777/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/xyz00777/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/xyz00777/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3bpcfg9842vvcka9g4rb6ab600j0yxmj-lix-2.91.1/share`
 - channels(xyz00777): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source

### Notify maintainers

@baloo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418654
