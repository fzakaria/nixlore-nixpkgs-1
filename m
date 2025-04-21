From: "esibun" <esibun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: obs-studio-plugins.looking-glass-obs
Date: Mon, 21 Apr 2025 16:33:30 +0000
Message-ID: <400555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400555
X-GitHub-Login: esibun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

The Looking Glass OBS plugin is failing to build due to a missing build input on GL/gl.h.  I'm using something similar to:
```
  let unstable = import <nixos-unstable> {};
...
  programs.obs-studio = {
    enable = true;
    package = unstable.obs-studio;
    plugins = with unstable.obs-studio-plugins; [
      looking-glass-obs
    ];
  };
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/295379300

### Relevant log output
```console
error: builder for '/nix/store/aiaq426168bzjjq5wj49mrsg0r3ksspp-looking-glass-obs-B7.drv' failed with exit code 2;
       last 25 log lines:
       > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
       > [ 80%] Built target lgmp
       > [ 83%] Linking C static library liblg_common.a
       > [ 83%] Built target lg_common
       > [ 86%] Generating version.c, _version.c
       > [ 88%] Creating object from effect/rgb24.effect
       > [ 88%] Generating version.c, _version.c
       > [ 94%] Building C object CMakeFiles/looking-glass-obs.dir/main.c.o
       > [ 94%] Building C object CMakeFiles/looking-glass-obs.dir/lg.c.o
       > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
       > [ 97%] Building C object CMakeFiles/looking-glass-obs.dir/version.c.o
       > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
       > /build/source/obs/lg.c:38:10: fatal error: GL/gl.h: No such file or directory
       >    38 | #include <GL/gl.h>
       >       |          ^~~~~~~~~
       > compilation terminated.
       > make[2]: *** [CMakeFiles/looking-glass-obs.dir/build.make:125: CMakeFiles/looking-glass-obs.dir/lg.c.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:207: CMakeFiles/looking-glass-obs.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/aiaq426168bzjjq5wj49mrsg0r3ksspp-looking-glass-obs-B7.drv'.
error: 1 dependencies of derivation '/nix/store/j9a2pxr46gh1m52mfc8rh8b298xqrzii-wrapped-obs-studio-31.0.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8vsygbyncmj43d6r9k0grf3b655i0mzi-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wx70v7blnk2vfhg5jfrp21lvj8d4laqz-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pffs1m5wn28p9kvnp3qi6m5f1x4xd23p-wrapped-obs-studio-31.0.3-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mk1ghg617dnpfbzakg4ibd0msnyzjx9s-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sl7xr1abd45ycc3lgnhbmcd8w9l78qns-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g8z74if174r1wmm2qnd1pqfsprcp8kmn-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rj0g4wdxg2yw1f89xy2ilaw6lddd7k62-nixos-system-esi-nixos-24.11.20250412.26d499f.drv' failed to build
error:
       … while calling the 'head' builtin
         at /nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source/lib/modules.nix:991:7:
          990|     // {
          991|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
          992|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderCommands':

       … while evaluating definitions from `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source/nixos/modules/system/activation/specialisation.nix':

       … while evaluating the option `specialisation.vfio.configuration.system.build.toplevel':

       … while evaluating definitions from `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: 1 dependencies of derivation '/nix/store/aiam3q4v0hjxd41x1ibnzb8mm9jxp183-references.nix.drv' failed to build
```
### Additional context

libGL is missing from buildInputs; overriding the attributes of the packages fixes the build.  Willing to submit a PR if you'd like.

Related: #396612

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`

### Notify maintainers

@alexbakker @babbaj @j-brn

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
GitHub: https://github.com/NixOS/nixpkgs/issues/400555
