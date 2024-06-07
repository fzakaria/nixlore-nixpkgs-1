From: "sleepynix" <sleepynix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice: trying to open the help crashes the application
Date: Fri, 07 Jun 2024 13:54:48 +0000
Message-ID: <318018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318018
X-GitHub-Login: sleepynix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to open the help will crash the application. 

### Steps To Reproduce
1. Start LibreOffice (currently 24.2.3.2, the "fresh" version in Nixpkgs stable 24.05)
2. Open the help by pressing F1 or through the menu
3. LO crashes

### Expected behavior
A new window opens showing the (offline) help for LO - or, if no offline help is installed, showing a dialog window with the option to load the online help in a browser.

### Additional context
If LO is opened via terminal, it prints the following when it crashes:

```
terminate called after throwing an instance of 'com::sun::star::uno::RuntimeException'
Fatal exception: Signal 6
Stack:
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libuno_sal.so.3(+0x40822)[0x7f001e94f822]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libuno_sal.so.3(+0x409da)[0x7f001e94f9da]
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6(+0x3ff30)[0x7f001e653f30]
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6(+0x8fefc)[0x7f001e6a3efc]
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6(gsignal+0x16)[0x7f001e653e86]
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6(abort+0xd7)[0x7f001e63c935]
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libstdc++.so.6(+0xacc0b)[0x7f001e2acc0b]
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libstdc++.so.6(+0xbc21a)[0x7f001e2bc21a]
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libstdc++.so.6(+0xbc285)[0x7f001e2bc285]
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libstdc++.so.6(__cxa_rethrow+0x48)[0x7f001e2bc528]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libfwklo.so(+0xac6d8)[0x7f001ccac6d8]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libfwklo.so(+0x1078db)[0x7f001cd078db]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsvxlo.so(+0x15d860)[0x7f001bb5d860]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsvxlo.so(+0x15e7be)[0x7f001bb5e7be]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsvxlo.so(+0x163ffe)[0x7f001bb63ffe]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsofficeapp.so(+0x3dbbf)[0x7f001e83ebbf]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsofficeapp.so(+0x3df4a)[0x7f001e83ef4a]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(+0x8cdd07)[0x7f0019ecdd07]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libuno_sal.so.3(+0x19852)[0x7f001e928852]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libuno_sal.so.3(+0x40922)[0x7f001e94f922]
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6(+0x3ff30)[0x7f001e653f30]
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgio-2.0.so.0(+0xf5419)[0x7f0016374419]
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgio-2.0.so.0(+0xf5cfd)[0x7f0016374cfd]
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgio-2.0.so.0(g_dbus_connection_register_object+0x154)[0x7f0016398824]
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgio-2.0.so.0(g_dbus_connection_export_menu_model+0xac)[0x7f001637543c]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvclplug_gtk3lo.so(+0x18211d)[0x7f001378211d]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvclplug_gtk3lo.so(+0x182517)[0x7f0013782517]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvclplug_gtk3lo.so(+0x1051e3)[0x7f00137051e3]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(+0x5bdf33)[0x7f0019bbdf33]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(+0x4e4ac9)[0x7f0019ae4ac9]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(+0x4e8dbc)[0x7f0019ae8dbc]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(+0x5c72a8)[0x7f0019bc72a8]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(_ZN10WorkWindowC2EPN3vcl6WindowEl+0x77)[0x7f0019bc7757]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvclplug_gtk3lo.so(+0x118769)[0x7f0013718769]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsfxlo.so(+0x20754e)[0x7f001c60754e]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsfxlo.so(+0x2107d3)[0x7f001c6107d3]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsfxlo.so(+0x21779d)[0x7f001c61779d]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsfxlo.so(+0x217afe)[0x7f001c617afe]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsfxlo.so(+0x1c4dad)[0x7f001c5c4dad]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsfxlo.so(+0x24b06f)[0x7f001c64b06f]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsfxlo.so(_ZN13SfxDispatcher7ExecuteEt11SfxCallModePK10SfxItemSetS3_t+0x1e2)[0x7f001c64eef2]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsfxlo.so(+0x29513b)[0x7f001c69513b]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsfxlo.so(+0x2954ee)[0x7f001c6954ee]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libfwklo.so(+0x2cfc8f)[0x7f001cecfc8f]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(_ZN4Menu6SelectEv+0x8a)[0x7f0019b5409a]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(+0x5c5a01)[0x7f0019bc5a01]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(_ZN16SalUserEventList18DispatchUserEventsEb+0x159)[0x7f0019e7e619]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvclplug_gtk3lo.so(+0xf9609)[0x7f00136f9609]
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libglib-2.0.so.0(+0x5be39)[0x7f001612be39]
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libglib-2.0.so.0(+0x5efd7)[0x7f001612efd7]
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libglib-2.0.so.0(g_main_context_iteration+0x2c)[0x7f001612f5cc]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvclplug_gtk3lo.so(+0xfa5b3)[0x7f00136fa5b3]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(+0x8c4779)[0x7f0019ec4779]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(_ZN11Application7ExecuteEv+0x65)[0x7f0019ec4fe5]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsofficeapp.so(+0x435e8)[0x7f001e8445e8]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libvcllo.so(_Z10ImplSVMainv+0x46)[0x7f0019ecf456]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/libsofficeapp.so(soffice_main+0x98)[0x7f001e86b018]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/soffice.bin[0x40106b]
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6(+0x2a10e)[0x7f001e63e10e]
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6(__libc_start_main+0x89)[0x7f001e63e1c9]
/nix/store/hvxm2zi1pmis7lj483r7zbrn3gba1w1d-libreoffice-24.2.3.2/lib/libreoffice/program/soffice.bin[0x4010a5]
```


### Notify maintainers
@7c6f434c 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.05 (Uakari), 24.05.20240605.0b8e7a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/axfhzzkixwwdmxlrma7k8f65214acvml-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318018
