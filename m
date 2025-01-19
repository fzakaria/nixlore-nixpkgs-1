From: "yuanw" <yuanw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.12-pyqt6-webengine-6.8.0: cannot build on darwin
Date: Sun, 19 Jan 2025 13:31:37 +0000
Message-ID: <375059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375059
X-GitHub-Login: yuanw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

when building  python3.13-pyqt6-webengine-6.8.0 or python3.12-pyqt6-webengine-6.8.0. on darwin, the following error would occurs.
```
builder for '/nix/store/jldxqxcvhg15q8bn85wpqwnqgqf8crf2-python3.13-pyqt6-webengine-6.8.0.drv' failed with exit code 1;
       last 36 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: qtPreHook
       > Running phase: qmakePrePhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2vrkcfmmyrf330zvyrkq9bkg80b290n8-PyQt6_WebEngine-6.8.0.tar.gz
       > source root is PyQt6_WebEngine-6.8.0
       > setting SOURCE_DATE_EPOCH to timestamp 1733496583 of file PyQt6_WebEngine-6.8.0/PKG-INFO
       > Running phase: patchPhase
       > applying patch /nix/store/190w0x39jkkarl38s96z5hag0xnf1zab-qvariant.patch
       > patching file sip/QtWebEngineCore/qwebengineframe.sip
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Querying qmake about your Qt installation...
       > /nix/store/ljklg8pncqc98acc25r78dz6llh21dk6-qtbase-6.8.1/bin/qmake -query
       > These bindings will be built: QtWebEngineCore, QtWebEngineQuick, QtWebEngineWidgets.
       > Generating the QtWebEngineCore bindings...
       > _in_process.py: /private/tmp/nix-build-python3.13-pyqt6-webengine-6.8.0.drv-0/PyQt6_WebEngine-6.8.0/sip/QtWebEngineCore/QtWebEngineCoremod.sip: line 28: column 9: 'QtWebChannel/QtWebChannelmod.sip' could not be found
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/jldxqxcvhg15q8bn85wpqwnqgqf8crf2-python3.13-pyqt6-webengine-6.8.0.drv'.
```

I see in QtWebEngineCoremod.sip, there is import statement for QtWebChannelmod.sip
```
%Module(name=PyQt6.QtWebEngineCore, keyword_arguments="Optional", use_limited_api=True)

%Import QtCore/QtCoremod.sip
%Import QtGui/QtGuimod.sip
%Import QtNetwork/QtNetworkmod.sip
%Import QtWebChannel/QtWebChannelmod.sip
```

i think the issue seems due to darwin's version of PyQt6 are missing `QHWebChannel.abi3.so` in `/nix/store/pba0k9dzk0l20wm8hn0wgqrii27c58l6-python3.12-pyqt6-6.8.0/lib/python3.12/site-packages/PyQt6` and `QtWebChannel` is missing `site-packages/PyQt6/bindings`

### Steps to reproduce

nix build "nixpkgs#python312Packages.pyqt6-webengine"


### Expected behaviour

package install correctly

### Screenshots

_No response_

### Relevant log output

```console
❯ nix build "nixpkgs#python312Packages.pyqt6-webengine"
error: builder for '/nix/store/63q6ghl6zrfy1kld7dwh81k9y380x9k2-python3.12-pyqt6-webengine-6.8.0.drv' failed with exit code 1;
       last 36 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: qtPreHook
       > Running phase: qmakePrePhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2vrkcfmmyrf330zvyrkq9bkg80b290n8-PyQt6_WebEngine-6.8.0.tar.gz
       > source root is PyQt6_WebEngine-6.8.0
       > setting SOURCE_DATE_EPOCH to timestamp 1733496583 of file PyQt6_WebEngine-6.8.0/PKG-INFO
       > Running phase: patchPhase
       > applying patch /nix/store/190w0x39jkkarl38s96z5hag0xnf1zab-qvariant.patch
       > patching file sip/QtWebEngineCore/qwebengineframe.sip
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Querying qmake about your Qt installation...
       > /nix/store/ljklg8pncqc98acc25r78dz6llh21dk6-qtbase-6.8.1/bin/qmake -query
       > These bindings will be built: QtWebEngineCore, QtWebEngineQuick, QtWebEngineWidgets.
       > Generating the QtWebEngineCore bindings...
       > _in_process.py: /private/tmp/nix-build-python3.12-pyqt6-webengine-6.8.0.drv-0/PyQt6_WebEngine-6.8.0/sip/QtWebEngineCore/QtWebEngineCoremod.sip: line 28: column 9: 'QtWebChannel/QtWebChannelmod.sip' could not be found
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/63q6ghl6zrfy1kld7dwh81k9y380x9k2-python3.12-pyqt6-webengine-6.8.0.drv'.

x
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/xb4yfxa32hsjpincdgjv7xdq9kyys8l9-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375059
