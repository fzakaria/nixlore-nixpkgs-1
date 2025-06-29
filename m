From: "bitscoper" <bitscoper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gtkd
Date: Sun, 29 Jun 2025 16:29:03 +0000
Message-ID: <421045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421045
X-GitHub-Login: bitscoper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to build the `tilix` package and the `gtkd` package will fail to be built.

### Relevant log output

```console
ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestText.d -ofdemos/gtkD/TestWindow/TestText.o
demos/gtkD/TestWindow/TestText.d(43): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
make: *** [GNUmakefile:274: demos/gtkD/TestWindow/TestText.o] Error 1
error: builder for '/nix/store/9cl1csimpwpp70bqrckn2b1dxi4wi7cr-gtkd-3.10.0.drv' failed with exit code 2;
       last 25 log lines:
       > ldc2 -O -Igenerated/gtkd -Igenerated/vte -c generated/vte/vte/c/types.d -ofgenerated/vte/vte/c/types.o
       > ar rcs libvted-3.a  generated/vte/vte/Pty.o generated/vte/vte/Regex.o generated/vte/vte/Terminal.o generated/vte/vte/Version.o generated/vte/vtec/vte.o generated/vte/vtec/vtetypes.o generated/vte/vte/c/functions.o generated/vte/vte/c/types.o
       > ranlib libvted-3.a
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ActivatableIF.d -ofgenerated/peas/peas/ActivatableIF.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ActivatableT.d -ofgenerated/peas/peas/ActivatableT.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ConfigurableIF.d -ofgenerated/peas/peas/ConfigurableIF.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ConfigurableT.d -ofgenerated/peas/peas/ConfigurableT.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/Engine.d -ofgenerated/peas/peas/Engine.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ExtensionBase.d -ofgenerated/peas/peas/ExtensionBase.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ExtensionSet.d -ofgenerated/peas/peas/ExtensionSet.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ObjectModule.d -ofgenerated/peas/peas/ObjectModule.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/PluginInfo.d -ofgenerated/peas/peas/PluginInfo.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/PluginManager.d -ofgenerated/peas/peas/PluginManager.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/PluginManagerView.d -ofgenerated/peas/peas/PluginManagerView.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peasc/peas.d -ofgenerated/peas/peasc/peas.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peasc/peastypes.d -ofgenerated/peas/peasc/peastypes.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/c/functions.d -ofgenerated/peas/peas/c/functions.o
       > ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/c/types.d -ofgenerated/peas/peas/c/types.o
       > ar rcs libpeasd-3.a  generated/peas/peas/ActivatableIF.o generated/peas/peas/ActivatableT.o generated/peas/peas/ConfigurableIF.o generated/peas/peas/ConfigurableT.o generated/peas/peas/Engine.o generated/peas/peas/ExtensionBase.o generated/peas/peas/ExtensionSet.o generated/peas/peas/ObjectModule.o generated/peas/peas/PluginInfo.o generated/peas/peas/PluginManager.o generated/peas/peas/PluginManagerView.o generated/peas/peasc/peas.o generated/peas/peasc/peastypes.o generated/peas/peas/c/functions.o generated/peas/peas/c/types.o
       > ranlib libpeasd-3.a
       > ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestText.d -ofdemos/gtkD/TestWindow/TestText.o
       > demos/gtkD/TestWindow/TestText.d(43): Error: identifier expected inside `debug(...)`, not `1`
       >         debug(1)
       >               ^
       > make: *** [GNUmakefile:274: demos/gtkD/TestWindow/TestText.o] Error 1
       For full logs, run:
         nix log /nix/store/9cl1csimpwpp70bqrckn2b1dxi4wi7cr-gtkd-3.10.0.drv
error: 1 dependencies of derivation '/nix/store/3jwnsvc6zkbp0sghmbw3656aw31bg0bn-tilix-1.9.6.drv' failed to build
```

### System metadata

 - **System:** `"x86_64-linux"`
 - **Host OS:** `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11pre822156.30e2e2857ba4`
 - **Multi-User?:** `Yes`
 - **Sandbox:** `Yes`
 - **Version:** `nix-env (Nix) 2.28.4`
 - **Channels (root):** `"android-nixpkgs, nixos"`
 - **nixpkgs:** `/nix/store/m4r122b6w8vqzaxxndsvm8q707ar89zp-nixos/nixos`

### Notify maintainers

Could not find the maintainers of the `gtkd` package from its [default.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/gtkd/default.nix) file. So, mentioning the maintainers of the `tilix` package instead, @midchildan and @jtbx.

---

**Note for Maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421045
