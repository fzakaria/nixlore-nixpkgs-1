From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: fix cross build
Date: Mon, 13 Jan 2025 19:36:25 +0000
Message-ID: <372927.r2547670613@nixpkgs.nixlore.dev>
In-Reply-To: <372927@nixpkgs.nixlore.dev>
References: <372927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372927#pullrequestreview-2547670613
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Breaks `pantheon.elementary-session-settings`
```
% nix-build . --no-out-link --fallback -A pkgs.pantheon.elementary-session-settings
this derivation will be built:
  /nix/store/x2xircxxk7p26j8pr4bxxz7qiqigr0nd-elementary-session-settings-8.0.1.drv                                                                                                                                   building '/nix/store/x2xircxxk7p26j8pr4bxxz7qiqigr0nd-elementary-session-settings-8.0.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/1vlf3x7d2l13idd7lfcg2zi43qifzrv9-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/w09mv54ybj39nfar9kz3w3cxjarjxc81-elementary-session-settings-8.0.1 --libdir=/nix/store/w09mv54ybj39nfar9kz3w3cxjarjxc81-elementary-session-settings-8.0.1/lib --libexec
dir=/nix/store/w09mv54ybj39nfar9kz3w3cxjarjxc81-elementary-session-settings-8.0.1/libexec --bindir=/nix/store/w09mv54ybj39nfar9kz3w3cxjarjxc81-elementary-session-settings-8.0.1/bin --sbindir=/nix/store/w09mv54ybj39
nfar9kz3w3cxjarjxc81-elementary-session-settings-8.0.1/sbin --includedir=/nix/store/w09mv54ybj39nfar9kz3w3cxjarjxc81-elementary-session-settings-8.0.1/include --mandir=/nix/store/w09mv54ybj39nfar9kz3w3cxjarjxc81-el
ementary-session-settings-8.0.1/share/man --infodir=/nix/store/w09mv54ybj39nfar9kz3w3cxjarjxc81-elementary-session-settings-8.0.1/share/info --localedir=/nix/store/w09mv54ybj39nfar9kz3w3cxjarjxc81-elementary-sessio
n-settings-8.0.1/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dmimeapps-list=false -Dfallback-session=GNOME -Ddetect-program-prefixes=true --sysconfdir=/nix/store/w09mv54ybj39nfar9
kz3w3cxjarjxc81-elementary-session-settings-8.0.1/etc -Dwayland=true
The Meson build system
Version: 1.6.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: elementary-session-settings
Project version: 8.0.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency gnome-settings-daemon found: YES 46.0
Program msgfmt found: YES (/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt)
Program msginit found: YES (/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msginit)
Program msgmerge found: YES (/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge)
Program xgettext found: YES (/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/xgettext)
Configuring pantheon.session using configuration
Configuring pantheon-wayland.session using configuration
session/meson.build:39: WARNING: Project does not target a minimum version but uses feature deprecated since '0.56.0': dependency.get_pkgconfig_variable. use dependency.get_variable(pkgconfig : ...) instead
Program desktop-file-install found: YES (/nix/store/1a68w7414qcrvh3dkmyk434jckrzg41s-desktop-file-utils-0.28/bin/desktop-file-install)
Program gnome-keyring-daemon found: YES (/nix/store/l30izcjb8myaswcg05lrrsq6bjc4xfl0-gnome-keyring-46.2/bin/gnome-keyring-daemon)
Program onboard found: YES (/nix/store/gkq0vn1apgsz0xj1s6vrj00qpj8rymy0-onboard-1.4.1/bin/onboard)
Program orca found: YES (/nix/store/bnrrg4k5bpclv9xp5vc8qcn455abvsqs-orca-47.3/bin/orca)
session/meson.build:75: WARNING: Project does not target a minimum version but uses feature deprecated since '0.55.0': ExternalProgram.path. use ExternalProgram.full_path() instead
session/meson.build:76: WARNING: Project does not target a minimum version but uses feature deprecated since '0.55.0': ExternalProgram.path. use ExternalProgram.full_path() instead
session/meson.build:77: WARNING: Project does not target a minimum version but uses feature deprecated since '0.55.0': ExternalProgram.path. use ExternalProgram.full_path() instead

session/meson.build:97:2: ERROR: File /nix/store/gkq0vn1apgsz0xj1s6vrj00qpj8rymy0-onboard-1.4.1/etc/xdg/autostart/onboard-autostart.desktop does not exist.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
