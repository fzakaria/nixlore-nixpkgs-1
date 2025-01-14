From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Tue, 14 Jan 2025 19:40:29 +0000
Message-ID: <373790.c2590959757@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2590959757
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > The meson should be installing the files in the launch scripts in the `rwxr-xr-x` mode by default.

![image](https://github.com/user-attachments/assets/ce4717f0-ffd4-4b02-be3d-885d7d9827d5)

For reference, the nix builder is running these commands, in order:
- `meson setup /build/source /build/source/.mesonpy-8gjake6s -Dbuildtype=release -Db_ndebug=if-release -Db_vscrt=md --native-file=/build/source/.mesonpy-8gjake6s/meson-python-native-file.ini`
- `ninja`

Full log
```
this derivation will be built:
  /nix/store/j0jsh9jf1nlqdgjjd7dgafsvmz2nmk84-bubblejail-0.9.4.1.drv
building '/nix/store/j0jsh9jf1nlqdgjjd7dgafsvmz2nmk84-bubblejail-0.9.4.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/xd77pki8c04anh1krlgmdr1vzzd4vj05-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tools/run_test_bubblejail.py
Running phase: patchPhase
applying patch /nix/store/rinp9i3k096wdl678nvwiq5byd54bjh0-scan-store.patch
patching file src/bubblejail/services.py
applying patch /nix/store/0a76vklaasn8ki4ymrc9x3ki9q93y88d-install-to-site-packages.patch
patching file meson.build
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
+ meson setup /build/source /build/source/.mesonpy-8gjake6s -Dbuildtype=release -Db_ndebug=if-release -Db_vscrt=md --native-file=/build/source/.mesonpy-8gjake6s/meson-python-native-file.ini
The Meson build system
Version: 1.6.0
Source dir: /build/source
Build dir: /build/source/.mesonpy-8gjake6s
Build type: native build
Project name: bubblejail
Project version: 0.9.4.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program python3 found: YES (/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3.12)
Program scdoc found: NO
Program man_generator.py found: YES (/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3.12 -B /build/source/docs/man_generator.py)
Program jinja2_run.py found: YES (/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3.12 -B /build/source/tools/jinja2_run.py)
Build targets in project: 5

bubblejail 0.9.4.1

  User defined options
    Native files: /build/source/.mesonpy-8gjake6s/meson-python-native-file.ini
    b_ndebug    : if-release
    b_vscrt     : md
    buildtype   : release

Found ninja-1.12.1 at /nix/store/byvgvqlh007flwk940c99zfgzrjg0zsg-ninja-1.12.1/bin/ninja
+ /nix/store/byvgvqlh007flwk940c99zfgzrjg0zsg-ninja-1.12.1/bin/ninja
[3/3] Generating tools/bubblejail_gui_qt_launch with a custom command (wrapped by meson to capture output)
[31/31] /build/source/data/usr-share/bubblejail/profiles/transmission-gtk.toml
Successfully built bubblejail-0.9.4.1-py3-none-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bubblejail-0.9.4.1-py3-none-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed bubblejail-0.9.4.1-py3-none-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/wgknc3n39gr595s3gnq58qimb9i82n3c-bubblejail-0.9.4.1
checking for references to /build/ in /nix/store/wgknc3n39gr595s3gnq58qimb9i82n3c-bubblejail-0.9.4.1...
patching script interpreter paths in /nix/store/wgknc3n39gr595s3gnq58qimb9i82n3c-bubblejail-0.9.4.1
stripping (with command strip and flags -S -p) in  /nix/store/wgknc3n39gr595s3gnq58qimb9i82n3c-bubblejail-0.9.4.1/lib /nix/store/wgknc3n39gr595s3gnq58qimb9i82n3c-bubblejail-0.9.4.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/3az8hfwx3ihpgyixk7f9bir5fbhfy4wl-bubblejail-0.9.4.1-dist
checking for references to /build/ in /nix/store/3az8hfwx3ihpgyixk7f9bir5fbhfy4wl-bubblejail-0.9.4.1-dist...
patching script interpreter paths in /nix/store/3az8hfwx3ihpgyixk7f9bir5fbhfy4wl-bubblejail-0.9.4.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: bubblejail
/nix/store/wgknc3n39gr595s3gnq58qimb9i82n3c-bubblejail-0.9.4.1
```
Note that `meson install` _is not_ being called, seemingly some other install method is happening. I will try to use a plain `stdenv.mkDerivation` call instead of `makePythonApplication`.
