From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.pyqt6
Date: Sun, 20 Oct 2024 03:05:33 +0000
Message-ID: <349903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349903
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. add `python311Packages.orange3` to NixOS configuration system
2. Rebuild system
3. Get error build

### Build log
```
[anifyuli@ThinkPad-X280:/etc/nixos]$ sudo nixos-rebuild switch 
building the system configuration...
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
error: builder for '/nix/store/8b01w19ymf8w9grnbsr7vhd1vccgxax2-python3.11-pyqt6-6.7.0.dev2404081550.drv' failed with exit code 1;
       last 25 log lines:
       >       |                                                                       ^~
       > /build/tmpk9b84pv2/QtCore/sipQtCoreQXmlStreamNamespaceDeclaration.cpp: In function ‘PyObject* slot_QXmlStreamNamespaceDeclaration___ne__(PyObject*, PyObject*)’:
       > /build/tmpk9b84pv2/QtCore/sipQtCoreQXmlStreamNamespaceDeclaration.cpp:107:72: error: ‘class QXmlStreamNamespaceDeclaration’ has no member named ‘operator!=’
       >   107 |             sipRes = sipCpp->::QXmlStreamNamespaceDeclaration::operator!=(*a0);
       >       |                                                                        ^~
       > /build/tmpk9b84pv2/QtCore/sipQtCoreQXmlStreamNamespaceDeclaration.cpp: In function ‘PyObject* slot_QXmlStreamNamespaceDeclaration___eq__(PyObject*, PyObject*)’:
       > /build/tmpk9b84pv2/QtCore/sipQtCoreQXmlStreamNamespaceDeclaration.cpp:136:72: error: ‘class QXmlStreamNamespaceDeclaration’ has no member named ‘operator==’
       >   136 |             sipRes = sipCpp->::QXmlStreamNamespaceDeclaration::operator==(*a0);
       >       |                                                                        ^~
       > make[1]: *** [Makefile:2481: sipQtCoreQXmlStreamNotationDeclaration.o] Error 1
       > /build/tmpk9b84pv2/QtCore/sipQtCoreQXmlStreamAttribute.cpp: In function ‘PyObject* slot_QXmlStreamAttribute___ne__(PyObject*, PyObject*)’:
       > /build/tmpk9b84pv2/QtCore/sipQtCoreQXmlStreamAttribute.cpp:211:61: error: ‘class QXmlStreamAttribute’ has no member named ‘operator!=’
       >   211 |             sipRes = sipCpp->::QXmlStreamAttribute::operator!=(*a0);
       >       |                                                             ^~
       > /build/tmpk9b84pv2/QtCore/sipQtCoreQXmlStreamAttribute.cpp: In function ‘PyObject* slot_QXmlStreamAttribute___eq__(PyObject*, PyObject*)’:
       > /build/tmpk9b84pv2/QtCore/sipQtCoreQXmlStreamAttribute.cpp:240:61: error: ‘class QXmlStreamAttribute’ has no member named ‘operator==’
       >   240 |             sipRes = sipCpp->::QXmlStreamAttribute::operator==(*a0);
       >       |                                                             ^~
       > make[1]: *** [Makefile:2488: sipQtCoreQXmlStreamNamespaceDeclaration.o] Error 1
       > make[1]: *** [Makefile:2495: sipQtCoreQXmlStreamAttribute.o] Error 1
       > make[1]: Leaving directory '/build/tmpk9b84pv2/QtCore'
       > make: *** [Makefile:68: sub-QtCore-make_first-ordered] Error 2
       > _in_process.py: 'make' failed returning 2
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/8b01w19ymf8w9grnbsr7vhd1vccgxax2-python3.11-pyqt6-6.7.0.dev2404081550.drv'.
error: 1 dependencies of derivation '/nix/store/xrdpcsb2c9csyz2l1z7lviwd3h7zyrkp-python3.11-pyqtgraph-0.13.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/715aq3sx4r5qnzkb9xmdaz9szl66wm83-python3.11-orange3-3.37.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j5i8dzb3n7dazdb3ldcvl5apamy215ci-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b6f6avxm1r2x0h69wvhgklwjdg41gdih-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pcjlg31ysw15i4k2xb25v96sp4hmc3ld-nixos-system-ThinkPad-X280-24.11.20241016.5785b6b.drv' failed to build

```
### Additional context

I haven't idea how to fix it

### Notify maintainers
@lucasew @mweinelt

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[anifyuli@ThinkPad-X280:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.11 (Vicuna), 24.11.20241016.5785b6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/xnjw9gmfmpppdj6bxpw6cfkspc3h6xwl-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349903
