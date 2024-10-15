From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pyqt6 (calibre dependency)
Date: Tue, 15 Oct 2024 17:43:14 +0000
Message-ID: <348845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348845
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Select calibre for installation.
2. nixos-rebuild to install.

### Build log
```
building the system configuration...
error: builder for '/nix/store/0nhmnczybdkh8xbhrdkr8nfrhbm15yvr-python3.12-pyqt6-6.7.0.dev2404081550.drv' failed with exit code 1;
       last 25 log lines:
       >  1796 |             sipRes = !sipCpp->::QUrl::operator<(*a0);
       >       |                                               ^
       >       |                                               operator=
       > /build/tmp642dn41w/QtCore/sipQtCoreQUrl.cpp: In function ‘PyObject* slot_QUrl___ne__(PyObject*, PyObject*)’:
       > /build/tmp642dn41w/QtCore/sipQtCoreQUrl.cpp:1825:46: error: ‘class QUrl’ has no member named ‘operator!=’; did you mean ‘operator=’?
       >  1825 |             sipRes = sipCpp->::QUrl::operator!=(*a0);
       >       |                                              ^~
       >       |                                              operator=
       > /build/tmp642dn41w/QtCore/sipQtCoreQUrl.cpp: In function ‘PyObject* slot_QUrl___eq__(PyObject*, PyObject*)’:
       > /build/tmp642dn41w/QtCore/sipQtCoreQUrl.cpp:1854:46: error: ‘class QUrl’ has no member named ‘operator==’; did you mean ‘operator=’?
       >  1854 |             sipRes = sipCpp->::QUrl::operator==(*a0);
       >       |                                              ^~
       >       |                                              operator=
       > /build/tmp642dn41w/QtCore/sipQtCoreQUrl.cpp: In function ‘PyObject* slot_QUrl___lt__(PyObject*, PyObject*)’:
       > /build/tmp642dn41w/QtCore/sipQtCoreQUrl.cpp:1883:46: error: ‘class QUrl’ has no member named ‘operator<’; did you mean ‘operator=’?
       >  1883 |             sipRes = sipCpp->::QUrl::operator<(*a0);
       >       |                                              ^
       >       |                                              operator=
       > make[1]: *** [Makefile:2537: sipQtCoreQUrlQuery.o] Error 1
       > make[1]: *** [Makefile:2544: sipQtCoreQUrl.o] Error 1
       > make[1]: Leaving directory '/build/tmp642dn41w/QtCore'
       > make: *** [Makefile:68: sub-QtCore-make_first-ordered] Error 2
       > _in_process.py: 'make' failed returning 2
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/0nhmnczybdkh8xbhrdkr8nfrhbm15yvr-python3.12-pyqt6-6.7.0.dev2404081550.drv'.
error: 1 dependencies of derivation '/nix/store/nrrm15pwmrh6x70i8vidix949d07awfn-calibre-7.16.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6m169z1iqxsbzklnrr0fmnqj42bxb7ia-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xyj9jww6bmhgik8rc99jn59l1nhkwchd-nixos-system-arrakis-24.11.20241014.a3c0b3b.drv' failed to build
```
Full log at https://gist.github.com/nipsy/dff86a5cd3f61723e33da069f59243fb.

### Additional context

No additional context to relate.

### Notify maintainers

@LunNova

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.14, NixOS, 24.11 (Vicuna), 24.11.20241014.a3c0b3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xnjw9gmfmpppdj6bxpw6cfkspc3h6xwl-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348845
