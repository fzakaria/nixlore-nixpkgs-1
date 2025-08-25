From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `4765af76`
Date: Mon, 25 Aug 2025 14:03:59 +0000
Message-ID: <352755.c3220433227@nixpkgs.nixlore.dev>
In-Reply-To: <352755@nixpkgs.nixlore.dev>
References: <352755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352755#issuecomment-3220433227
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observe different failure on master:

```
error: builder for '/nix/store/c0rfxghy85674vkmxs8if1bimx9m3mfk-python3.13-triton-3.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > error: Multiple top-level packages discovered in a flat-layout: ['lib', 'cmake', 'include', 'unittest', 'third_party'].
       >
       > To avoid accidental inclusion of unwanted files or directories,
       > setuptools will not proceed with this build.
       >
       > If you are trying to create a single distribution with multiple packages
       > on purpose, you should not rely on automatic discovery.
       > Instead, consider the following options:
       >
       > 1. set up custom discovery (`find` directive with `include` or `exclude`)
       > 2. use a `src-layout`
       > 3. explicitly set `py_modules` or `packages` with a list of names
       >
       > To find more information, look for "package discovery" on setuptools docs.
       >
       > ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
       For full logs, run:
         nix log /nix/store/c0rfxghy85674vkmxs8if1bimx9m3mfk-python3.13-triton-3.2.0.drv
error: 1 dependencies of derivation '/nix/store/mrc8i7gd9vqapmj0i3cc70fgg430v059-python3.13-torch-2.7.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/jmh0az34nhy3vha8hjd22z5nly1m9i82-python3-3.13.6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8yjs982xhxx0v8rnhn13ih30sfjj6qa0-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zixga06yya160388hkh137piz8scz3cd-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/il0gyq7i5cd7xjm9kwc4pzjxry6b0xin-dbus-1.drv' failed to build
```
