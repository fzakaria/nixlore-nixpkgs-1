From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use fingerprint for reader `10a5:9800`
Date: Sun, 27 Oct 2024 07:18:28 +0000
Message-ID: <324624.c2439886011@nixpkgs.nixlore.dev>
In-Reply-To: <324624@nixpkgs.nixlore.dev>
References: <324624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324624#issuecomment-2439886011
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm use hint https://github.com/NixOS/nixpkgs/issues/324624?ysclid=m2r6wt0onc689895423#issuecomment-2225370110  make ovrerlay from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libfprint-tod/default.nix
but
```
Installing libfprint/tod/libfprint-2-tod.so.1 to /nix/store/4c774ahh874ky21944bmgxzv48npmryc-libfprint-tod-1.94.7+tod1/lib
Installing libfprint/tod/fpi-enums.h to /nix/store/4c774ahh874ky21944bmgxzv48npmryc-libfprint-tod-1.94.7+tod1/include/libfprint-2/tod-1
Installing libfprint/libfprint-2.so.2.0.0 to /nix/store/4c774ahh874ky21944bmgxzv48npmryc-libfprint-tod-1.94.7+tod1/lib
Installing libfprint/70-libfprint-2.rules to /nix/store/cw7m8vly5kqgygrsy3yfishcavsaiqvp-systemd-minimal-libs-256.6/lib/udev/rules.d
Traceback (most recent call last):
  File "/nix/store/rrpijgwiw3y1qfvbyzi18qiap02fkp3r-meson-1.5.2/lib/python3.12/site-packages/mesonbuild/mesonmain.py", line 191, in run
    return options.run_func(options)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rrpijgwiw3y1qfvbyzi18qiap02fkp3r-meson-1.5.2/lib/python3.12/site-packages/mesonbuild/minstall.py", line 869, in run
    installer.do_install(datafilename)
  File "/nix/store/rrpijgwiw3y1qfvbyzi18qiap02fkp3r-meson-1.5.2/lib/python3.12/site-packages/mesonbuild/minstall.py", line 549, in do_install
    self.install_targets(d, dm, destdir, fullprefix)
  File "/nix/store/rrpijgwiw3y1qfvbyzi18qiap02fkp3r-meson-1.5.2/lib/python3.12/site-packages/mesonbuild/minstall.py", line 746, in install_targets
    file_copied = self.do_copyfile(fname, outname, makedirs=(dm, outdir))
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rrpijgwiw3y1qfvbyzi18qiap02fkp3r-meson-1.5.2/lib/python3.12/site-packages/mesonbuild/minstall.py", line 415, in do_copyfile
    dirmaker.makedirs(outdir, exist_ok=True)
  File "/nix/store/rrpijgwiw3y1qfvbyzi18qiap02fkp3r-meson-1.5.2/lib/python3.12/site-packages/mesonbuild/minstall.py", line 108, in makedirs
    self.makedirs_impl(path, exist_ok=exist_ok)
  File "/nix/store/rrpijgwiw3y1qfvbyzi18qiap02fkp3r-meson-1.5.2/lib/python3.12/site-packages/mesonbuild/minstall.py", line 315, in makedirs
    os.makedirs(*args, **kwargs)
  File "<frozen os>", line 215, in makedirs
  File "<frozen os>", line 225, in makedirs
PermissionError: [Errno 13] Permission denied: '/nix/store/cw7m8vly5kqgygrsy3yfishcavsaiqvp-systemd-minimal-libs-256.6/lib/udev'

ERROR: Unhandled python OSError. This is probably not a Meson bug, but an issue with your build environment.
error: builder for '/nix/store/jk2lqcn2br61mmcdl4iavf51y5sx2pbi-libfprint-tod-1.94.7+tod1.drv' failed with exit code 13
error: 1 dependencies of derivation '/nix/store/r9844k432b24mvbrskfp6j93y7lbbnql-fprintd-tod-1.90.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cnj80pgspzrrncb3ijg6pznng37v7sp9-libfprint-2-tod1-goodix-0.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nsic0l7wlkhbi0m8mihb3avq41ly6xvr-chfn.pam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sal2cc0kj38fym1d9jk8gbyxwkl37fr5-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/filj47zsdgfwnf8yzapzgpc98sav7nrp-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/66jmr549q9jcz1312yc3y3c6pygii0v2-nixos-system-andrew-24.11pre697431.86e78d3d2084.drv' failed to build
```
overlay
```
{ lib
, libfprint
, fetchFromGitLab
}:

# for the curious, "tod" means "Touch OEM Drivers" meaning it can load
# external .so's.
libfprint.overrideAttrs ({ postPatch ? "", mesonFlags ? [], ... }: let
  version = "1.94.7+tod1";
in  {
  pname = "libfprint-tod";
  inherit version;

  src = fetchFromGitLab {
    domain = "gitlab.freedesktop.org";
    owner = "3v1n0";
    repo = "libfprint";
    rev = "v${version}";
    sha256 = "sha256-q6m/J5GH86/z/mKnrYoanhKWR7+reKIRHqhDOUkknFA=";
  };

  mesonFlags = [
    # Include virtual drivers for fprintd tests
    "-Ddrivers=all"
    "-Dudev_hwdb_dir=${placeholder "out"}/lib/udev/hwdb.d"
  ];

  meta = with lib; {
    homepage = "https://gitlab.freedesktop.org/3v1n0/libfprint";
    description = "Library designed to make it easy to add support for consumer fingerprint readers, with support for loaded drivers";
    license = licenses.lgpl21;
    platforms = platforms.linux;
    maintainers = with maintainers; [ grahamc ];
  };
})
```
