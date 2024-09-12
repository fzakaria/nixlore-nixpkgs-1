From: "ldesousa" <ldesousa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QGis fails to start with an exception
Date: Thu, 12 Sep 2024 09:11:01 +0000
Message-ID: <341351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341351
X-GitHub-Login: ldesousa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
QGis does not start, reporting an exception in the command line. Both from the main and from "unstable".

### Steps To Reproduce
```
$ nix profile install nixpkgs#qgis

$ qgis

(process:54090): Gtk-WARNING **: 10:00:16.481: Locale not supported by C library.
	Using the fallback 'C' locale.
Gtk-Message: 10:00:16.482: Failed to load module "xapp-gtk3-module"
Gtk-Message: 10:00:16.539: Failed to load module "canberra-gtk-module"
Gtk-Message: 10:00:16.540: Failed to load module "canberra-gtk-module"
Warning: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 4.3, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 0, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize 0, samples 1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::CompatibilityProfile)
Warning: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 4.3, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 0, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize 0, samples 1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::CompatibilityProfile)
Fatal: Could not initialize GLX
QGIS died on signal -1Could not attach to process.  If your uid matches the uid of the target
process, check the setting of /proc/sys/kernel/yama/ptrace_scope, or try
again as the root user.  For more details, see /etc/sysctl.d/10-ptrace.conf
ptrace: Operation not permitted.
No thread selected
No stack.
gdb returned 256
Aborted (core dumped)

$ nix profile remove qgis
removing 'flake:nixpkgs#legacyPackages.x86_64-linux.qgis'

$ nix profile install nixpkgs/nixpkgs-unstable#qgis

$ qgis

(process:54631): Gtk-WARNING **: 10:01:07.774: Locale not supported by C library.
	Using the fallback 'C' locale.
Gtk-Message: 10:01:07.775: Failed to load module "xapp-gtk3-module"
Gtk-Message: 10:01:07.817: Failed to load module "canberra-gtk-module"
Gtk-Message: 10:01:07.818: Failed to load module "canberra-gtk-module"
Warning: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 4.3, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 0, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize 0, samples 1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::CompatibilityProfile)
Warning: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 4.3, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 0, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize 0, samples 1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::CompatibilityProfile)
Fatal: Could not initialize GLX
QGIS died on signal -1Could not attach to process.  If your uid matches the uid of the target
process, check the setting of /proc/sys/kernel/yama/ptrace_scope, or try
again as the root user.  For more details, see /etc/sysctl.d/10-ptrace.conf
ptrace: Operation not permitted.
No thread selected
No stack.
gdb returned 256
Aborted (core dumped)
```
### Expected behavior
The programme should start without exceptions.

### Additional context
Nix 2.24.5 on Ubuntu 24.04.
```
$ nix --version
nix (Nix) 2.24.5

$ uname -a
Linux Symbolic 6.8.0-44-generic #44-Ubuntu SMP PREEMPT_DYNAMIC Tue Aug 13 13:35:26 UTC 2024 x86_64 x86_64 x86_64 GNU/Linux
```
### Notify maintainers

@imincik
@l0b0
@nialov
@sikmir
@willcohen
@lsix

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 13 paths will be fetched (2.17 MiB download, 17.12 MiB unpacked):
  /nix/store/7jk4jrd99ngnm9iczcf63mfxqba0ak2y-diffutils-3.10
  /nix/store/ar0h9xsf4mlhajdnj2gw13fgrhaikhq9-ed-1.20.2
  /nix/store/fv56zpi80jpakbfmv16r60xvyqwzff6r-file-5.45
  /nix/store/fnq94lw19pnwdl9p8zhfrad4jmlgxlbr-findutils-4.10.0
  /nix/store/9hifsxkcrkvvb712ghnr3gy5g1aiym2d-gawk-5.2.2
  /nix/store/q6x5ag0rns4swggcyvcgd1x5i488ws6c-gnu-config-2024-01-01
  /nix/store/axrdky652lsmif6m5i8b55q91v4ly4gy-gnumake-4.4.1
  /nix/store/gjlh1zvckhz0qv795lnzgw2zciklbzj2-gnused-4.9
  /nix/store/6f0a5rlnjd0fq36msy5fk00yjkwqlgk2-nix-info
  /nix/store/7wg4bz2sika3wd7541rndbnwcq6k9h8v-patch-2.7.6
  /nix/store/k97fic16vmpf9z6vjx5dgd6rxcvv5wwh-patchelf-0.15.0
  /nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux
  /nix/store/9l3havpzc3w1xggd19l5c395az4yh449-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/q6x5ag0rns4swggcyvcgd1x5i488ws6c-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/7jk4jrd99ngnm9iczcf63mfxqba0ak2y-diffutils-3.10' from 'https://cache.nixos.org'...
copying path '/nix/store/ar0h9xsf4mlhajdnj2gw13fgrhaikhq9-ed-1.20.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fv56zpi80jpakbfmv16r60xvyqwzff6r-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/fnq94lw19pnwdl9p8zhfrad4jmlgxlbr-findutils-4.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9hifsxkcrkvvb712ghnr3gy5g1aiym2d-gawk-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/axrdky652lsmif6m5i8b55q91v4ly4gy-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gjlh1zvckhz0qv795lnzgw2zciklbzj2-gnused-4.9' from 'https://cache.nixos.org'...
copying path '/nix/store/k97fic16vmpf9z6vjx5dgd6rxcvv5wwh-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9l3havpzc3w1xggd19l5c395az4yh449-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/7wg4bz2sika3wd7541rndbnwcq6k9h8v-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/6f0a5rlnjd0fq36msy5fk00yjkwqlgk2-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-44-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.5`
 - nixpkgs: `/nix/store/88wskw5ssly5xdqy9wi8ax03diqpibmc-source`


```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341351
