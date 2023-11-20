From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dbus-cplusplus aarch64
Date: Mon, 20 Nov 2023 15:38:11 +0000
Message-ID: <268533.c1819303598@nixpkgs.nixlore.dev>
In-Reply-To: <268533@nixpkgs.nixlore.dev>
References: <268533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268533#issuecomment-1819303598
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah... I guess both buildInputs and nativeBuildInputs use the host arch, not build arch.  `depsBuildBuild` seems to work.  Some progress with
```
          (final: prev: {
            dbus_cplusplus = prev.dbus_cplusplus.overrideAttrs (old: {
              # https://github.com/NixOS/nixpkgs/issues/268533
              depsBuildBuild = [
                pkgs.autoreconfHook
                pkgs.gcc
                pkgs.pkg-config
                pkgs.expat
                pkgs.dbus
              ];
              patches = old.patches ++ [
                ./dbus-cplusplus-tools-cxx.patch
              ];
              preAutoreconf = ''
                cp ${./ax_prog_cc_for_build.m4} m4/
                cp ${./ax_prog_cxx_for_build.m4} m4/
              '';
            });
          })
```
but it's now using aarch64 headers and libs for linking the tool.  I modified the patch to overload CXXFLAGS and LDFLAGS but it looks like the issue is actually pkgconfig is finding aarch64 packages.

There's no `AC_CHECK_LIB_FOR_BUILD` afaict and I'm not excited to set forth on the adventure of writing it myself.

I wonder if it would be easier to split this into two packages... actually maybe I can just patch uses of dbusxx-* with the binaries from the build-arch package (are they distributed?)
