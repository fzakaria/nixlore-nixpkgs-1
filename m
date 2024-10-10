From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] darwin.system_cmds: use mkAppleDerivation
Date: Thu, 10 Oct 2024 22:38:31 +0000
Message-ID: <347814.patch.9ea9221a1ef4@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/9ea9221a1ef4a952c8e20d413cd80bf64a56f0c6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/default.nix  |   2 +-
 .../system_cmds/default.nix                   | 161 -----
 .../system_cmds/meson.build                   | 545 ----------------
 .../system_cmds/meson.build.in                | 614 ++++++++++++++++++
 .../system_cmds/package.nix                   | 109 ++++
 ...lability-checks-to-vm_purgeable_stat.patch |  42 ++
 .../apple-source-releases/versions.json       |   4 +
 7 files changed, 770 insertions(+), 707 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/system_cmds/patches/0001-Add-availability-checks-to-vm_purgeable_stat.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 7377e9ace53f..83d82849d8e5 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -314,7 +314,7 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
     network_cmds    = callPackage ./network_cmds/package.nix { };
     file_cmds       = callPackage ./file_cmds/package.nix { };
     shell_cmds      = callPackage ./shell_cmds/package.nix { };
-    system_cmds     = applePackage "system_cmds"       "macos-14.3"      "sha256-qFp9nkzsq9uQ7zoyfvO+3gvDlc7kaPvn6luvmO/Io30=" {};
+    system_cmds     = callPackage ./system_cmds/package.nix { };
     text_cmds       = applePackage "text_cmds"         "osx-10.11.6"     "sha256-KSebU7ZyUsPeqn51nzuGNaNxs9pvmlIQQdkWXIVzDxw=" {};
     top             = applePackage "top"               "osx-10.11.6"     "sha256-jbz64ODogtpNyLpXGSZj1jCBdFPVXcVcBkL1vc7g5qQ=" {};
     PowerManagement = callPackage ./PowerManagement/package.nix { };
diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix
deleted file mode 100644
index 7bd3cae118eb..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix
+++ /dev/null
@@ -1,161 +0,0 @@
-{
-  lib,
-  stdenv,
-  stdenvNoCC,
-  appleDerivation,
-  fetchFromGitHub,
-  runCommand,
-  gawk,
-  meson,
-  ninja,
-  pkg-config,
-  libdispatch,
-  libmalloc,
-  libplatform,
-  Librpcsvc,
-  libutil,
-  ncurses,
-  openbsm,
-  pam,
-  xnu,
-  CoreFoundation,
-  CoreSymbolication,
-  DirectoryService,
-  IOKit,
-  Kernel,
-  Libc,
-  OpenDirectory,
-  WebKit,
-}:
-
-let
-  OpenDirectoryPrivate = stdenvNoCC.mkDerivation (finalAttrs: {
-    name = "apple-private-framework-OpenDirectory";
-    version = "146";
-
-    src = fetchFromGitHub {
-      owner = "apple-oss-distributions";
-      repo = "OpenDirectory";
-      rev = "OpenDirectory-${finalAttrs.version}";
-      hash = "sha256-6fSl8PasCZSBfe0ftaePcBuSEO3syb6kK+mfDI6iR7A=";
-    };
-
-    dontConfigure = true;
-    dontBuild = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p "$out/include/CFOpenDirectory" "$out/include/OpenDirectory"
-      install -t "$out/include/CFOpenDirectory" \
-        Core/CFOpenDirectoryPriv.h \
-        Core/CFODTrigger.h
-      touch "$out/include/CFOpenDirectory/CFOpenDirectoryConstantsPriv.h"
-      install -t "$out/include/OpenDirectory" \
-        Framework/OpenDirectoryPriv.h \
-        Framework/NSOpenDirectoryPriv.h
-
-      runHook postInstall
-    '';
-  });
-
-  libmallocPrivate = stdenvNoCC.mkDerivation {
-    pname = "libmalloc-private";
-    version = lib.getVersion libmalloc;
-
-    inherit (libmalloc) src;
-
-    dontConfigure = true;
-    dontBuild = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p "$out/include"
-      cp -r private/*.h "$out/include"
-
-      runHook postInstall
-    '';
-  };
-
-  # Private xnu headers that are part of the source tree but not in the xnu derivation.
-  xnuPrivate = stdenvNoCC.mkDerivation {
-    pname = "xnu-private";
-    version = lib.getVersion xnu;
-
-    inherit (xnu) src;
-
-    dontConfigure = true;
-    dontBuild = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p "$out/include"
-      cp libsyscall/wrappers/spawn/spawn_private.h "$out/include"
-
-      runHook postInstall
-    '';
-  };
-in
-appleDerivation (finalAttrs: {
-  nativeBuildInputs = [
-    gawk
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    libdispatch
-    libplatform
-    Librpcsvc
-    libutil
-    ncurses
-    openbsm
-    pam
-    xnu
-    CoreFoundation
-    CoreSymbolication
-    DirectoryService
-    IOKit
-    Kernel
-    OpenDirectory
-  ];
-
-  postPatch = ''
-    # Replace hard-coded, impure system paths with the output path in the store.
-    sed -e "s|PATH=[^;]*|PATH='$out/bin'|" -i "pagesize/pagesize.sh"
-  '';
-
-  # A vendored meson.build is used instead of the upstream Xcode project.
-  # This is done for a few reasons:
-  # - The upstream project causes `xcbuild` to crash.
-  #   See: https://github.com/facebookarchive/xcbuild/issues/188;
-  # - Achieving the same flexibility regarding SDK version would require modifying the
-  #   Xcode project, but modifying Xcode projects without using Xcode is painful; and
-  # - Using Meson allows the derivation to leverage the robust Meson support in nixpkgs,
-  #   and it allows it to use Meson features to simplify the build (e.g., generators).
-  preConfigure = ''
-    substitute '${./meson.build}' meson.build \
-      --subst-var-by kernel '${Kernel}' \
-      --subst-var-by libc_private '${Libc}' \
-      --subst-var-by libmalloc_private '${libmallocPrivate}' \
-      --subst-var-by opendirectory '${OpenDirectory}' \
-      --subst-var-by opendirectory_private '${OpenDirectoryPrivate}' \
-      --subst-var-by xnu '${xnu}' \
-      --subst-var-by xnu_private '${xnuPrivate}' \
-      --subst-var-by version '${finalAttrs.version}'
-    cp '${./meson.options}' meson.options
-  '';
-
-  mesonFlags = [ (lib.mesonOption "sdk_version" stdenv.hostPlatform.darwinSdkVersion) ];
-
-  meta = {
-    platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [
-      shlevy
-      matthewbauer
-    ];
-  };
-})
diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build
deleted file mode 100644
index af08b5074bef..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build
+++ /dev/null
@@ -1,545 +0,0 @@
-# Build settings based on the upstream Xcode project.
-# See: https://github.com/apple-oss-distributions/system_cmds/blob/main/system_cmds.xcodeproj/project.pbxproj
-
-
-# Project settings
-project('system_cmds', 'c', version : '@version@')
-
-if host_machine.system() != 'linux'
-  add_project_arguments('-D__FreeBSD__', language : 'c')
-endif
-
-sdk_version = get_option('sdk_version')
-
-
-# Dependencies
-cc = meson.get_compiler('c')
-# Upstream uses awk to process `.gperf` files instead of gperf, which can’t process them.
-fake_gperf = find_program('awk', required : true)
-
-## Frameworks
-core_foundation = dependency('appleframeworks', modules : 'CoreFoundation')
-core_symbolication = dependency('appleframeworks', modules : 'CoreSymbolication')
-directory_service = dependency('appleframeworks', modules : 'DirectoryService')
-iokit = dependency('appleframeworks', modules : 'IOKit')
-kernel = declare_dependency(include_directories : '@kernel@/Library/Frameworks/Kernel.framework/Headers')
-open_directory = dependency('appleframeworks', modules : 'OpenDirectory')
-
-## Private Headers
-cfopen_directory = declare_dependency(
-    dependencies : declare_dependency(
-        compile_args :[ '-iframework', '@opendirectory@/Library/Frameworks/OpenDirectory.framework/Frameworks' ],
-   ),
-    include_directories : '@opendirectory_private@/include',
-)
-libc_private = declare_dependency(include_directories : '@libc_private@/include')
-libmalloc_private = declare_dependency(include_directories : '@libmalloc_private@/include')
-
-xnu_include_dirs = [
-    '@xnu@/include/bsd',
-    '@xnu@/include/libkern',
-    '@xnu@/include/iokit',
-    '@xnu@/include/osfmk',
-    '@xnu_private@/include'
-]
-if sdk_version.version_compare('>=10.13')
-    xnu_include_dirs += '@xnu@/include/san'
-endif
-xnu_private = declare_dependency(
-    compile_args : [
-        # Suppresses suffixing symbols with '$UNIX2003', which causes link failures.
-        '-D__DARWIN_ONLY_UNIX_CONFORMANCE=1',
-        # Make sure Darwin is correctly detected as macOS
-        '-DPLATFORM_MacOSX=1',
-        # Access private definitions
-        '-DPRIVATE=1'
-    ],
-    include_directories : xnu_include_dirs
-)
-
-## Libraries
-ncurses = dependency('ncurses')
-openbsm = cc.find_library('bsm')
-pam = cc.find_library('pam')
-
-# Feature Tests
-if sdk_version.version_compare('<12')
-    add_project_arguments('-DkIOMainPortDefault=kIOMasterPortDefault', language : 'c')
-    add_project_arguments('-DIOMainPort=IOMasterPort', language : 'c')
-endif
-
-
-# Generators
-pgperf = generator(
-    fake_gperf,
-    arguments : [ '-f', meson.source_root() + '/getconf/fake-gperf.awk', '@INPUT@' ],
-    capture : true,
-    output : '@BASENAME@.gperf.c'
-)
-
-
-# Binaries
-executable('ac', install : true, sources : 'ac/ac.c')
-install_man('ac/ac.8')
-
-executable('accton', install : true, sources : 'accton/accton.c')
-install_man('accton/accton.8')
-
-executable(
-    'arch',
-    build_by_default : sdk_version.version_compare('>=11'),
-    dependencies : [ core_foundation ],
-    install : sdk_version.version_compare('>=11'),
-    sources : 'arch/arch.c'
-)
-install_man(
-    'arch/arch.1',
-    'arch/machine.1'
-)
-
-executable(
-    'at',
-    c_args : [
-        '-DDAEMON_UID=1',
-        '-DDAEMON_GID=1',
-        '-DDEFAULT_AT_QUEUE=\'a\'',
-        '-DDEFAULT_BATCH_QUEUE=\'b\'',
-        '-DPERM_PATH="/usr/lib/cron"',
-    ],
-    install : true,
-    sources : [
-        'at/at.c',
-        'at/panic.c',
-        'at/parsetime.c',
-        'at/perm.c'
-    ]
-)
-install_man('at/at.1')
-
-executable(
-    'atrun',
-    c_args : [ '-DDAEMON_UID=1', '-DDAEMON_GID=1' ],
-    include_directories : 'at',
-    install : true,
-    sources : [
-        'atrun/atrun.c',
-        'atrun/gloadavg.c'
-    ]
-)
-install_man('atrun/atrun.8')
-
-executable(
-    'chkpasswd',
-    c_args : '-DUSE_PAM',
-    dependencies : [ core_foundation, open_directory, pam ],
-    install : true,
-    sources : [
-        'chkpasswd/file_passwd.c',
-        'chkpasswd/nis_passwd.c',
-        'chkpasswd/od_passwd.c',
-        'chkpasswd/pam_passwd.c',
-        'chkpasswd/passwd.c',
-        'chkpasswd/stringops.c'
-    ]
-)
-install_man('chkpasswd/chkpasswd.8')
-
-executable(
-    'chpass',
-    dependencies : [ core_foundation, cfopen_directory, directory_service, open_directory ],
-    install : true,
-    sources : [
-        'chpass/chpass.c',
-        'chpass/edit.c',
-        'chpass/field.c',
-        'chpass/open_directory.c',
-        'chpass/table.c',
-        'chpass/util.c'
-    ]
-)
-install_man('chpass/chpass.1')
-
-executable('cpuctl', install : true, sources : 'cpuctl/cpuctl.c')
-install_man('cpuctl/cpuctl.8')
-
-executable('dmesg', install : true, sources : 'dmesg/dmesg.c')
-install_man('dmesg/dmesg.8')
-
-executable(
-    'dynamic_pager',
-    c_args : '-DNO_DIRECT_RPC',
-    install : true,
-    sources : 'dynamic_pager/dynamic_pager.c'
-)
-install_man('dynamic_pager/dynamic_pager.8')
-
-executable(
-    'fs_usage',
-    # Requires 'ktrace/session.h'
-    build_by_default : false,
-    install : false,
-    sources : 'fs_usage/fs_usage.c'
-)
-# install_man('fs_usage/fs_usage.1')
-
-executable(
-    'gcore',
-    # Requires XPC private APIs
-    build_by_default : false and sdk_version.version_compare('>=11'),
-    install : false and sdk_version.version_compare('>=11'),
-    sources : [
-        'gcore/convert.c',
-        'gcore/corefile.c',
-        'gcore/dyld.c',
-        'gcore/dyld_shared_cache.c',
-        'gcore/main.c',
-        'gcore/sparse.c',
-        'gcore/threads.c',
-        'gcore/utils.c',
-        'gcore/vanilla.c',
-        'gcore/vm.c'
-    ]
-)
-# install_man('gcore/gcore-internal.1', 'gcore/gcore.1')
-
-executable(
-    'getconf',
-    c_args : '-DAPPLE_GETCONF_UNDERSCORE',
-    include_directories : 'getconf',
-    install : true,
-    sources : [
-        'getconf/getconf.c',
-    ] + pgperf.process(
-        [
-            'getconf/confstr.gperf',
-            'getconf/limits.gperf',
-            'getconf/unsigned_limits.gperf',
-            'getconf/progenv.gperf',
-            'getconf/sysconf.gperf',
-            'getconf/pathconf.gperf'
-        ]
-   )
-)
-install_man('getconf/getconf.1')
-
-executable(
-    'getty',
-    install : true,
-    sources : [
-        'getty/chat.c',
-        'getty/init.c',
-        'getty/main.c',
-        'getty/subr.c'
-    ]
-)
-install_man(
-    'getty/getty.8',
-    'getty/gettytab.5',
-    'getty/ttys.5'
-)
-
-executable('hostinfo', install : true, sources : 'hostinfo/hostinfo.c')
-install_man('hostinfo/hostinfo.8')
-
-executable(
-    'iosim',
-    dependencies : [ core_foundation, iokit ],
-    include_directories : 'at',
-    install : true,
-    sources : 'iosim/iosim.c'
-)
-install_man('iosim/iosim.1')
-
-executable(
-    'iostat',
-    dependencies : [ core_foundation, iokit ],
-    install : true,
-    sources : 'iostat/iostat.c'
-)
-install_man('iostat/iostat.8')
-
-executable(
-    'kpgo',
-    dependencies : [ xnu_private ],
-    install : true,
-    sources : 'kpgo/kpgo.c'
-)
-# No man pages for `kpgo`
-
-executable(
-    'latency',
-    build_by_default : sdk_version.version_compare('>=12'),
-    dependencies : ncurses,
-    install : sdk_version.version_compare('>=12'),
-    sources : 'latency/latency.c'
-)
-if sdk_version.version_compare('>=12')
-    install_man('latency/latency.1')
-endif
-
-executable(
-    'login',
-    # Requires SoftLinking/WeakLinking.h and end-point security entitlements
-    build_by_default : false,
-    c_args : '-DUSE_BSM_AUDIT=1',
-    dependencies : [ openbsm, xnu_private ],
-    install : false,
-    sources : [
-        'login/login.c',
-        'login/login_audit.c'
-    ]
-)
-# install_man('login/login.1')
-
-executable(
-    'lskq',
-    build_by_default : sdk_version.version_compare('>=12'),
-    install : sdk_version.version_compare('>=12'),
-    sources : 'lskq/lskq.c'
-)
-if sdk_version.version_compare('>=12')
-    install_man('lskq/lskq.1')
-endif
-
-executable(
-    'lsmp',
-    build_by_default : sdk_version.version_compare('>=12'),
-    install : sdk_version.version_compare('>=12'),
-    sources : [
-        'lsmp/lsmp.c',
-        'lsmp/port_details.c',
-        'lsmp/task_details.c'
-    ]
-)
-if sdk_version.version_compare('>=12')
-    install_man('lsmp/lsmp.1')
-endif
-
-executable(
-    'ltop',
-    install : true,
-    sources : 'ltop/ltop.c'
-)
-install_man('ltop/ltop.1')
-
-executable('mean', install : true, sources : 'mean/mean.c')
-# No man pages for `mean`.
-
-executable(
-    'memory_pressure',
-    dependencies : [ xnu_private ],
-    install : true,
-    sources : 'memory_pressure/memory_pressure.c'
-)
-install_man('memory_pressure/memory_pressure.1')
-
-executable('mkfile', install : true, sources : 'mkfile/mkfile.c')
-install_man('mkfile/mkfile.8')
-
-executable(
-    'mslutil',
-    build_by_default : sdk_version.version_compare('>=10.13'),
-    dependencies : [ libmalloc_private ],
-    install : sdk_version.version_compare('>=10.13'),
-    sources : 'mslutil/mslutil.c'
-)
-if sdk_version.version_compare('>=10.13')
-    install_man('mslutil/mslutil.1')
-endif
-
-executable('newgrp', install : true, sources : 'newgrp/newgrp.c')
-install_man('newgrp/newgrp.1')
-
-executable('nologin', install : true, sources : 'nologin/nologin.c')
-install_man(
-    'nologin/nologin.5',
-    'nologin/nologin.8'
-)
-
-executable(
-    'nvram',
-    c_args : '-DTARGET_OS_BRIDGE=0',
-    dependencies : [ core_foundation, iokit, libc_private, xnu_private ],
-    install : true,
-    sources : 'nvram/nvram.c'
-)
-install_man('nvram/nvram.8')
-
-custom_target(
-    'pagesize',
-    command : [ 'cp', '@INPUT@', '@OUTPUT@' ],
-    install : true,
-    install_dir : get_option('bindir'),
-    install_mode : 'r-xr-xr-x',
-    input : 'pagesize/pagesize.sh',
-    output : 'pagesize'
-)
-install_man('pagesize/pagesize.1')
-
-executable(
-    'passwd',
-    dependencies : [ core_foundation, cfopen_directory, directory_service, open_directory, pam ],
-    install : true,
-    sources : [
-        'passwd/file_passwd.c',
-        'passwd/nis_passwd.c',
-        'passwd/od_passwd.c',
-        'passwd/pam_passwd.c',
-        'passwd/passwd.c'
-    ]
-)
-install_man('passwd/passwd.1')
-
-executable(
-    'proc_uuid_policy',
-    install : true,
-    sources : 'proc_uuid_policy/proc_uuid_policy.c'
-)
-install_man('proc_uuid_policy/proc_uuid_policy.1')
-
-executable('purge', install : true, sources : 'purge/purge.c')
-install_man('purge/purge.8')
-
-executable(
-    'pwd_mkdb',
-    c_args : [ '-D_PW_NAME_LEN=MAXLOGNAME', '-D_PW_YPTOKEN="__YP!"' ],
-    install : true,
-    sources : [
-        'pwd_mkdb/pw_scan.c',
-        'pwd_mkdb/pwd_mkdb.c'
-    ]
-)
-install_man('pwd_mkdb/pwd_mkdb.8')
-
-executable(
-    'reboot',
-    # Requires IOKitUser kext APIs
-    build_by_default : false,
-    install : false,
-    sources : 'reboot/reboot.c'
-)
-# install_man('reboot/reboot.8')
-
-executable(
-    'sa',
-    c_args : '-DAHZV1',
-    install : true,
-    sources : [
-        'sa/db.c',
-        'sa/main.c',
-        'sa/pdb.c',
-        'sa/usrdb.c'
-    ]
-)
-install_man('sa/sa.8')
-
-executable(
-    'sc_usage',
-    build_by_default : sdk_version.version_compare('>=12'),
-    dependencies : ncurses,
-    install : sdk_version.version_compare('>=12'),
-    sources : 'sc_usage/sc_usage.c'
-)
-if sdk_version.version_compare('>=12')
-    install_man('sc_usage/sc_usage.1')
-endif
-
-executable('shutdown',
-    # Requires IOKitUser kext APIs
-    build_by_default : false,
-    install : false,
-    sources : 'shutdown/shutdown.c'
-)
-# install_man('shutdown/shutdown.8')
-
-executable(
-    'stackshot',
-    build_by_default : sdk_version.version_compare('>=10.13'),
-    dependencies : [ xnu_private ],
-    install : sdk_version.version_compare('>=10.13'),
-    sources : 'stackshot/stackshot.c'
-)
-# No man pages for `stackshot`.
-
-executable('sync', install : true, sources : 'sync/sync.c')
-# No man pages for `sync`.
-
-executable('sysctl', install : true, sources : 'sysctl/sysctl.c')
-install_man(
-    'sysctl/sysctl.8',
-    'sysctl/sysctl.conf.5'
-)
-
-executable(
-    'taskpolicy',
-    build_by_default : sdk_version.version_compare('>=11'),
-    dependencies : [ xnu_private ],
-    install : sdk_version.version_compare('>=11'),
-    sources : 'taskpolicy/taskpolicy.c'
-)
-if sdk_version.version_compare('>=11')
-    install_man('taskpolicy/taskpolicy.8')
-endif
-
-executable('vifs', install : true, sources : 'vifs/vifs.c')
-install_man('vifs/vifs.8')
-
-executable(
-    'vipw',
-    install : true,
-    sources : [
-        'vipw/pw_util.c',
-        'vipw/vipw.c'
-    ]
-)
-install_man('vipw/vipw.8')
-
-executable('vm_purgeable_stat',
-    build_by_default : sdk_version.version_compare('>=11'),
-    install : sdk_version.version_compare('>=11'),
-    sources : 'vm_purgeable_stat/vm_purgeable_stat.c'
-)
-if sdk_version.version_compare('>=11')
-    install_man('vm_purgeable_stat/vm_purgeable_stat.1')
-endif
-
-executable('vm_stat', install : true, sources : 'vm_stat/vm_stat.c')
-install_man('vm_stat/vm_stat.1')
-
-executable('wait4path', install : true, sources : 'wait4path/wait4path.c')
-install_man('wait4path/wait4path.1')
-
-executable('wordexp-helper', install : true, sources : 'wordexp-helper/wordexp-helper.c')
-# No man pages for `wordexp-helper`.
-
-executable('zdump', include_directories : 'zic', install : true, sources : 'zdump/zdump.c')
-install_man('zdump/zdump.8')
-
-executable('zic', install : true, sources : 'zic/zic.c')
-install_man('zic/zic.8')
-
-executable(
-    'zlog',
-    build_by_default : sdk_version.version_compare('>=11'),
-    c_args : '-DKERN_NOT_FOUND=56',
-    dependencies : [ core_foundation, core_symbolication ],
-    install : sdk_version.version_compare('>=11'),
-    sources : [
-        'zlog/SymbolicationHelper.c',
-        'zlog/zlog.c',
-    ]
-)
-if sdk_version.version_compare('>=11')
-    install_man('zlog/zlog.1')
-endif
-
-executable(
-    'zprint',
-    # Requires IOKitUser kext APIs
-    build_by_default : false,
-    dependencies: [ kernel ],
-    install : false,
-    sources : 'zprint/zprint.c'
-)
-# install_man('zprint/zprint.1')
-
diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in
new file mode 100644
index 000000000000..0651d2a617b9
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in
@@ -0,0 +1,614 @@
+# Build settings based on the upstream Xcode project.
+# See: https://github.com/apple-oss-distributions/system_cmds/blob/main/system_cmds.xcodeproj/project.pbxproj
+
+
+# Project settings
+project('system_cmds', 'c', version : '@version@')
+
+add_project_arguments(
+    '-D__FreeBSD__',
+    # Suppresses suffixing symbols with '$UNIX2003', which causes link failures.
+    '-D__DARWIN_ONLY_UNIX_CONFORMANCE=1',
+    # Make sure Darwin is correctly detected as macOS
+    '-DPLATFORM_MacOSX=1',
+    # Access private definitions
+    '-DPRIVATE=1',
+    # From bsd/sys/private_event.h in xnu
+    '-Dkqueue_id_t=uint64_t',
+    language : 'c',
+)
+sdk_version = get_option('sdk_version')
+
+
+# Dependencies
+cc = meson.get_compiler('c')
+# Upstream uses awk to process `.gperf` files instead of gperf, which can’t process them.
+fake_gperf = find_program('awk', required : true)
+
+## Frameworks
+core_foundation = dependency('appleframeworks', modules : 'CoreFoundation')
+core_symbolication = dependency('appleframeworks', modules : 'CoreSymbolication')
+directory_service = dependency('appleframeworks', modules : 'DirectoryService')
+iokit = dependency('appleframeworks', modules : 'IOKit')
+open_directory = dependency('appleframeworks', modules : 'OpenDirectory')
+cfopen_directory = dependency('appleframeworks', modules : 'CFOpenDirectory')
+
+
+## Libraries
+dbm = cc.find_library('dbm')
+ncurses = dependency('ncurses')
+openbsm = cc.find_library('bsm')
+pam = cc.find_library('pam')
+
+# Feature Tests
+if sdk_version.version_compare('<12')
+    add_project_arguments(
+        '-DIOMainPort=IOMasterPort',
+        '-DkIOMainPortDefault=kIOMasterPortDefault',
+        language : 'c'
+    )
+endif
+
+
+# Generators
+pgperf = generator(
+    fake_gperf,
+    arguments : [ '-f', meson.source_root() + '/getconf/fake-gperf.awk', '@INPUT@' ],
+    capture : true,
+    output : '@BASENAME@.gperf.c',
+)
+
+
+# Binaries
+executable(
+    'ac',
+    install : true,
+    sources : 'ac/ac.c',
+)
+install_man('ac/ac.8')
+
+executable(
+    'accton',
+    install : true,
+    sources : 'accton/accton.c',
+)
+install_man('accton/accton.8')
+
+executable(
+    'arch',
+    build_by_default : sdk_version.version_compare('>=11'),
+    dependencies : [ core_foundation ],
+    install : sdk_version.version_compare('>=11'),
+    sources : 'arch/arch.c',
+)
+if sdk_version.version_compare('>=11')
+    install_man(
+        'arch/arch.1',
+        'arch/machine.1',
+    )
+endif
+
+executable(
+    'at',
+    c_args : [
+        '-DDAEMON_UID=1',
+        '-DDAEMON_GID=1',
+        '-DDEFAULT_AT_QUEUE=\'a\'',
+        '-DDEFAULT_BATCH_QUEUE=\'b\'',
+        '-DPERM_PATH="/usr/lib/cron"',
+    ],
+    install : true,
+    sources : [
+        'at/at.c',
+        'at/panic.c',
+        'at/parsetime.c',
+        'at/perm.c',
+    ],
+)
+install_man('at/at.1')
+
+executable(
+    'atrun',
+    c_args : [
+        '-DDAEMON_UID=1',
+        '-DDAEMON_GID=1',
+    ],
+    include_directories : 'at',
+    install : true,
+    sources : [
+        'atrun/atrun.c',
+        'atrun/gloadavg.c',
+    ]
+)
+install_man('atrun/atrun.8')
+
+executable(
+    'chkpasswd',
+    c_args : [ '-DUSE_PAM' ],
+    dependencies : [ core_foundation, open_directory, pam ],
+    install : true,
+    sources : [
+        'chkpasswd/file_passwd.c',
+        'chkpasswd/nis_passwd.c',
+        'chkpasswd/od_passwd.c',
+        'chkpasswd/pam_passwd.c',
+        'chkpasswd/passwd.c',
+        'chkpasswd/stringops.c'
+    ],
+)
+install_man('chkpasswd/chkpasswd.8')
+
+executable(
+    'chpass',
+    dependencies : [ core_foundation, cfopen_directory, open_directory ],
+    install : true,
+    sources : [
+        'chpass/chpass.c',
+        'chpass/edit.c',
+        'chpass/field.c',
+        'chpass/open_directory.c',
+        'chpass/table.c',
+        'chpass/util.c',
+    ]
+)
+install_man('chpass/chpass.1')
+
+executable(
+    'cpuctl',
+    install : true,
+    sources : 'cpuctl/cpuctl.c'
+)
+install_man('cpuctl/cpuctl.8')
+
+executable(
+    'dmesg',
+    install : true,
+    sources : 'dmesg/dmesg.c',
+)
+install_man('dmesg/dmesg.8')
+
+executable(
+    'dynamic_pager',
+    c_args : '-DNO_DIRECT_RPC',
+    install : true,
+    sources : 'dynamic_pager/dynamic_pager.c',
+)
+install_man('dynamic_pager/dynamic_pager.8')
+
+executable(
+    'fs_usage',
+    # Requires 'ktrace/session.h'
+    build_by_default : false,
+    c_args : [
+        '-DTARGET_OS_EXCLAVECORE=0',
+        '-DTARGET_OS_EXCLAVEKIT=0',
+    ],
+    # dependencies : [ libutil ],
+    install : false,
+    sources : 'fs_usage/fs_usage.c',
+)
+install_man('fs_usage/fs_usage.1')
+
+executable(
+    'gcore',
+    # Requires XPC private APIs
+    build_by_default : false and sdk_version.version_compare('>=11'),
+    install : false and sdk_version.version_compare('>=11'),
+    sources : [
+        'gcore/convert.c',
+        'gcore/corefile.c',
+        'gcore/dyld.c',
+        'gcore/dyld_shared_cache.c',
+        'gcore/main.c',
+        'gcore/sparse.c',
+        'gcore/threads.c',
+        'gcore/utils.c',
+        'gcore/vanilla.c',
+        'gcore/vm.c',
+    ]
+)
+# install_man('gcore/gcore-internal.1', 'gcore/gcore.1')
+
+executable(
+    'getconf',
+    c_args : '-DAPPLE_GETCONF_UNDERSCORE',
+    include_directories : 'getconf',
+    install : true,
+    sources : [
+        'getconf/getconf.c',
+        pgperf.process(
+            [
+                'getconf/confstr.gperf',
+                'getconf/limits.gperf',
+                'getconf/unsigned_limits.gperf',
+                'getconf/progenv.gperf',
+                'getconf/sysconf.gperf',
+                'getconf/pathconf.gperf',
+            ]
+       ),
+   ]
+)
+install_man('getconf/getconf.1')
+
+executable(
+    'getty',
+    install : true,
+    sources : [
+        'getty/chat.c',
+        'getty/init.c',
+        'getty/main.c',
+        'getty/subr.c',
+    ]
+)
+install_man(
+    'getty/getty.8',
+    'getty/gettytab.5',
+    'getty/ttys.5',
+)
+
+executable(
+    'hostinfo',
+    install : true,
+    sources : 'hostinfo/hostinfo.c',
+)
+install_man('hostinfo/hostinfo.8')
+
+executable(
+    'iosim',
+    dependencies : [ core_foundation, iokit ],
+    include_directories : 'at',
+    install : true,
+    sources : 'iosim/iosim.c',
+)
+install_man('iosim/iosim.1')
+
+executable(
+    'iostat',
+    dependencies : [ core_foundation, iokit ],
+    install : true,
+    sources : 'iostat/iostat.c',
+)
+install_man('iostat/iostat.8')
+
+executable(
+    'kpgo',
+    install : true,
+    sources : 'kpgo/kpgo.c',
+)
+# No man pages for `kpgo`
+
+executable(
+    'latency',
+    build_by_default : sdk_version.version_compare('>=12'),
+    dependencies : [ ncurses ],
+    install : sdk_version.version_compare('>=12'),
+    sources : 'latency/latency.c',
+)
+if sdk_version.version_compare('>=12')
+    install_man('latency/latency.1')
+endif
+
+executable(
+    'login',
+    # Requires SoftLinking/WeakLinking.h and end-point security entitlements
+    build_by_default : false,
+    c_args : '-DUSE_BSM_AUDIT=1',
+    dependencies : [ openbsm ],
+    install : false,
+    sources : [
+        'login/login.c',
+        'login/login_audit.c',
+    ]
+)
+# install_man('login/login.1')
+
+executable(
+    'lskq',
+    build_by_default : sdk_version.version_compare('>=12'),
+    install : sdk_version.version_compare('>=12'),
+    sources : 'lskq/lskq.c',
+)
+if sdk_version.version_compare('>=12')
+    install_man('lskq/lskq.1')
+endif
+
+executable(
+    'lsmp',
+    build_by_default : sdk_version.version_compare('>=12'),
+    install : sdk_version.version_compare('>=12'),
+    sources : [
+        'lsmp/lsmp.c',
+        'lsmp/port_details.c',
+        'lsmp/task_details.c'
+    ]
+)
+if sdk_version.version_compare('>=12')
+    install_man('lsmp/lsmp.1')
+endif
+
+executable(
+    'ltop',
+    install : true,
+    sources : 'ltop/ltop.c',
+)
+install_man('ltop/ltop.1')
+
+executable(
+    'mean',
+    install : true,
+    sources : 'mean/mean.c',
+)
+# No man pages for `mean`.
+
+executable(
+    'memory_pressure',
+    c_args : ['-include', 'stdint.h'],
+    install : true,
+    sources : 'memory_pressure/memory_pressure.c',
+)
+install_man('memory_pressure/memory_pressure.1')
+
+executable(
+    'mkfile',
+    install : true,
+    sources : 'mkfile/mkfile.c',
+)
+install_man('mkfile/mkfile.8')
+
+executable(
+    'mslutil',
+    build_by_default : sdk_version.version_compare('>=10.13'),
+    install : sdk_version.version_compare('>=10.13'),
+    sources : 'mslutil/mslutil.c',
+)
+if sdk_version.version_compare('>=10.13')
+    install_man('mslutil/mslutil.1')
+endif
+
+executable(
+    'newgrp',
+    install : true,
+    sources : 'newgrp/newgrp.c',
+)
+install_man('newgrp/newgrp.1')
+
+executable(
+    'nologin',
+    install : true,
+    sources : 'nologin/nologin.c',
+)
+install_man(
+    'nologin/nologin.5',
+    'nologin/nologin.8',
+)
+
+executable(
+    'nvram',
+    c_args : [
+        '-DTARGET_OS_BRIDGE=0',
+        '-DkIONVRAMDeletePropertyKeyWRet="IONVRAM-DELETEWRET-PROPERTY"',
+    ],
+    dependencies : [ core_foundation, iokit ],
+    install : true,
+    sources : 'nvram/nvram.c',
+)
+install_man('nvram/nvram.8')
+
+custom_target(
+    'pagesize',
+    command : [ 'cp', '@INPUT@', '@OUTPUT@' ],
+    install : true,
+    install_dir : get_option('bindir'),
+    install_mode : 'r-xr-xr-x',
+    input : 'pagesize/pagesize.sh',
+    output : 'pagesize',
+)
+install_man('pagesize/pagesize.1')
+
+executable(
+    'passwd',
+    dependencies : [ core_foundation, cfopen_directory, open_directory, pam ],
+    install : true,
+    sources : [
+        'passwd/file_passwd.c',
+        'passwd/nis_passwd.c',
+        'passwd/od_passwd.c',
+        'passwd/pam_passwd.c',
+        'passwd/passwd.c',
+    ]
+)
+install_man('passwd/passwd.1')
+
+executable(
+    'proc_uuid_policy',
+    install : true,
+    sources : 'proc_uuid_policy/proc_uuid_policy.c',
+)
+install_man('proc_uuid_policy/proc_uuid_policy.1')
+
+executable(
+    'purge',
+    install : true,
+    sources : 'purge/purge.c',
+)
+install_man('purge/purge.8')
+
+executable(
+    'pwd_mkdb',
+    c_args : [
+        '-D_PW_NAME_LEN=MAXLOGNAME',
+        '-D_PW_YPTOKEN="__YP!"',
+    ],
+    dependencies : [ dbm ],
+    install : true,
+    sources : [
+        'pwd_mkdb/pw_scan.c',
+        'pwd_mkdb/pwd_mkdb.c',
+    ]
+)
+install_man('pwd_mkdb/pwd_mkdb.8')
+
+executable(
+    'reboot',
+    # Requires IOKitUser kext APIs
+    build_by_default : false,
+    install : false,
+    sources : 'reboot/reboot.c',
+)
+# install_man('reboot/reboot.8')
+
+executable(
+    'sa',
+    c_args : '-DAHZV1',
+    dependencies : [ dbm ],
+    install : true,
+    sources : [
+        'sa/db.c',
+        'sa/main.c',
+        'sa/pdb.c',
+        'sa/usrdb.c',
+    ]
+)
+install_man('sa/sa.8')
+
+executable(
+    'sc_usage',
+    build_by_default : sdk_version.version_compare('>=12'),
+    dependencies : ncurses,
+    install : sdk_version.version_compare('>=12'),
+    sources : 'sc_usage/sc_usage.c',
+)
+if sdk_version.version_compare('>=12')
+    install_man('sc_usage/sc_usage.1')
+endif
+
+executable('shutdown',
+    # Requires IOKitUser kext APIs
+    build_by_default : false,
+    install : false,
+    sources : 'shutdown/shutdown.c',
+)
+# install_man('shutdown/shutdown.8')
+
+executable(
+    'stackshot',
+    # Requires private entitlements
+    build_by_default : false and sdk_version.version_compare('>=10.13'),
+    install : false and sdk_version.version_compare('>=10.13'),
+    sources : 'stackshot/stackshot.c',
+)
+# No man pages for `stackshot`.
+
+executable(
+    'sync',
+    install : true,
+    sources : 'sync/sync.c',
+)
+# No man pages for `sync`.
+
+executable(
+    'sysctl',
+    install : true,
+    sources : 'sysctl/sysctl.c',
+)
+install_man(
+    'sysctl/sysctl.8',
+    'sysctl/sysctl.conf.5',
+)
+
+executable(
+    'taskpolicy',
+    build_by_default : sdk_version.version_compare('>=11'),
+    install : sdk_version.version_compare('>=11'),
+    sources : 'taskpolicy/taskpolicy.c',
+)
+if sdk_version.version_compare('>=11')
+    install_man('taskpolicy/taskpolicy.8')
+endif
+
+executable(
+    'vifs',
+    install : true,
+    sources : 'vifs/vifs.c',
+)
+install_man('vifs/vifs.8')
+
+executable(
+    'vipw',
+    install : true,
+    sources : [
+        'vipw/pw_util.c',
+        'vipw/vipw.c',
+    ],
+)
+install_man('vipw/vipw.8')
+
+executable('vm_purgeable_stat',
+    build_by_default : sdk_version.version_compare('>=11'),
+    install : sdk_version.version_compare('>=11'),
+    sources : 'vm_purgeable_stat/vm_purgeable_stat.c',
+)
+if sdk_version.version_compare('>=11')
+    install_man('vm_purgeable_stat/vm_purgeable_stat.1')
+endif
+
+executable(
+    'vm_stat',
+    install : true,
+    sources : 'vm_stat/vm_stat.c',
+)
+install_man('vm_stat/vm_stat.1')
+
+executable(
+    'wait4path',
+    install : true,
+    sources : 'wait4path/wait4path.c',
+)
+install_man('wait4path/wait4path.1')
+
+executable(
+    'wordexp-helper',
+    install : true,
+    sources : 'wordexp-helper/wordexp-helper.c',
+)
+# No man pages for `wordexp-helper`.
+
+executable(
+    'zdump',
+    include_directories : 'zic',
+    install : true,
+    sources : 'zdump/zdump.c',
+)
+install_man('zdump/zdump.8')
+
+executable(
+    'zic',
+    install : true,
+    sources : 'zic/zic.c',
+)
+install_man('zic/zic.8')
+
+executable(
+    'zlog',
+    build_by_default : sdk_version.version_compare('>=11'),
+    c_args : '-DKERN_NOT_FOUND=56',
+    dependencies : [ core_foundation, core_symbolication ],
+    install : sdk_version.version_compare('>=11'),
+    sources : [
+        'zlog/SymbolicationHelper.c',
+        'zlog/zlog.c',
+    ],
+)
+if sdk_version.version_compare('>=11')
+    install_man('zlog/zlog.1')
+endif
+
+executable(
+    'zprint',
+    # Requires IOKitUser kext APIs
+    build_by_default : false,
+    install : false,
+    sources : 'zprint/zprint.c',
+)
+# install_man('zprint/zprint.1')
+
diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
new file mode 100644
index 000000000000..ba2314470bce
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  apple-sdk,
+  apple-sdk_12,
+  mkAppleDerivation,
+  ncurses,
+  openpam,
+  pkg-config,
+  stdenv,
+  stdenvNoCC,
+}:
+
+let
+  libdispatch = apple-sdk.sourceRelease "libdispatch"; # Has to match the version of the SDK
+
+  Libc = apple-sdk_12.sourceRelease "Libc";
+  libmalloc = apple-sdk_12.sourceRelease "libmalloc";
+  OpenDirectory = apple-sdk_12.sourceRelease "OpenDirectory";
+
+  libplatform = apple-sdk_12.sourceRelease "libplatform";
+  xnu = apple-sdk_12.sourceRelease "xnu";
+
+  privateHeaders = stdenvNoCC.mkDerivation {
+    name = "system_cmds-deps-private-headers";
+
+    buildCommand = ''
+      install -D -t "$out/include/CFOpenDirectory" \
+        '${OpenDirectory}/Core/CFOpenDirectoryPriv.h' \
+        '${OpenDirectory}/Core/CFODTrigger.h'
+      touch "$out/include/CFOpenDirectory/CFOpenDirectoryConstantsPriv.h"
+
+      install -D -t "$out/include/IOKit" \
+        '${xnu}/iokit/IOKit/IOKitKeysPrivate.h'
+
+      install -D -t "$out/include/OpenDirectory" \
+        '${OpenDirectory}/Framework/OpenDirectoryPriv.h' \
+        '${OpenDirectory}/Framework/NSOpenDirectoryPriv.h'
+
+      install -D -t "$out/include/System/sys" \
+        '${xnu}/bsd/sys/proc.h' \
+        '${xnu}/bsd/sys/proc_uuid_policy.h'
+
+      install -D -t "$out/include" \
+        '${libmalloc}/private/stack_logging.h' \
+        '${libplatform}/private/_simple.h' \
+        '${xnu}/libsyscall/wrappers/spawn/spawn_private.h'
+
+      cp -r '${libdispatch}/private' "$out/include/dispatch"
+      # Work around availability headers compatibility issue when building with an unprocessed SDK.
+      chmod -R u+w "$out/include/dispatch"
+      find "$out/include/dispatch" -name '*.h' -exec sed -i {} -e 's/, bridgeos([^)]*)//g' \;
+
+      install -D -t "$out/include/kern" \
+        '${xnu}/osfmk/kern/debug.h'
+
+      install -D -t "$out/include/mach" \
+        '${xnu}/osfmk/mach/coalition.h'
+
+      install -D -t "$out/include/os" \
+        '${Libc}/os/assumes.h' \
+        '${xnu}/libkern/os/base_private.h'
+
+      install -D -t "$out/include/sys" \
+        '${xnu}/bsd/sys/csr.h' \
+        '${xnu}/bsd/sys/pgo.h' \
+        '${xnu}/bsd/sys/kern_memorystatus.h' \
+        '${xnu}/bsd/sys/reason.h' \
+        '${xnu}/bsd/sys/resource.h' \
+        '${xnu}/bsd/sys/spawn_internal.h' \
+        '${xnu}/bsd/sys/stackshot.h'
+
+      # Older source releases depend on CrashReporterClient.h, but it’s not publicly available.
+      touch "$out/include/CrashReporterClient.h"
+    '';
+  };
+in
+mkAppleDerivation {
+  releaseName = "system_cmds";
+
+  xcodeHash = "sha256-KYOKLOwJyHwIQmIdCCN+UtiqKSr8NLPJudIOiznbfMw=";
+
+  patches = [
+    # Use availability checks to fall back to older APIs on older macOS versions.
+    ./patches/0001-Add-availability-checks-to-vm_purgeable_stat.patch
+  ];
+
+  postPatch = ''
+    # Replace hard-coded, impure system paths with the output path in the store.
+    sed -e "s|PATH=[^;]*|PATH='$out/bin'|" -i "pagesize/pagesize.sh"
+  '';
+
+  preConfigure = ''
+    export NIX_CFLAGS_COMPILE+=" -iframework $SDKROOT/System/Library/Frameworks/OpenDirectory.framework/Frameworks"
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
+
+  buildInputs = [
+    apple-sdk.privateFrameworksHook
+    ncurses
+    openpam
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  mesonFlags = [ (lib.mesonOption "sdk_version" stdenv.hostPlatform.darwinSdkVersion) ];
+
+  meta.description = "System commands for Darwin";
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/patches/0001-Add-availability-checks-to-vm_purgeable_stat.patch b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/patches/0001-Add-availability-checks-to-vm_purgeable_stat.patch
new file mode 100644
index 000000000000..08e5b68cad8f
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/patches/0001-Add-availability-checks-to-vm_purgeable_stat.patch
@@ -0,0 +1,42 @@
+From 18a676bc44a8bc24374ab35a258a18049b56b6d4 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Mon, 2 Sep 2024 21:46:34 -0400
+Subject: [PATCH] Add availability checks to vm_purgeable_stat
+
+---
+ vm_purgeable_stat/vm_purgeable_stat.c | 12 ++++++++++--
+ 1 file changed, 10 insertions(+), 2 deletions(-)
+
+diff --git a/vm_purgeable_stat/vm_purgeable_stat.c b/vm_purgeable_stat/vm_purgeable_stat.c
+index 330704d..9d9041b 100644
+--- a/vm_purgeable_stat/vm_purgeable_stat.c
++++ b/vm_purgeable_stat/vm_purgeable_stat.c
+@@ -88,7 +88,11 @@ int get_task_from_pid(int pid, task_t *task)
+ 		fprintf(stderr, "%s\n", PRIV_ERR_MSG);
+ 		return -1;
+ 	}
+-	kr = task_inspect_for_pid(mach_task_self(), pid, task);
++	if (__builtin_available(macOS 11.3, *)) {
++		kr = task_inspect_for_pid(mach_task_self(), pid, task);
++	} else {
++		kr = task_for_pid(mach_task_self(), pid, task);
++	}
+ 	if (kr != KERN_SUCCESS) {
+ 		fprintf(stderr, "Failed to get task port for pid: %d\n", pid);
+ 		return -1;
+@@ -128,7 +132,11 @@ int get_system_tasks(task_array_t *tasks, mach_msg_type_number_t *count)
+ 	vm_deallocate(mach_task_self(), (vm_address_t)psets, (vm_size_t)psetCount * sizeof(mach_port_t));
+ 
+ 	/* convert the processor-set-priv to a list of tasks for the processor set */
+-	ret = processor_set_tasks_with_flavor(pset_priv, TASK_FLAVOR_INSPECT, tasks, count);
++	if (__builtin_available(macOS 11.0, *)) {
++		ret = processor_set_tasks_with_flavor(pset_priv, TASK_FLAVOR_INSPECT, tasks, count);
++	} else {
++		ret = processor_set_tasks(pset_priv, tasks, count);
++	}
+ 	if (ret != KERN_SUCCESS) {
+ 		fprintf(stderr, "processor_set_tasks_with_flavor() failed: %s\n", mach_error_string(ret));
+ 		return -1;
+-- 
+2.44.1
+
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index b15516803c7b..912ca5da4338 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -66,5 +66,9 @@
   "shell_cmds": {
     "hash": "sha256-kmEOprkiJGMVcl7yHkGX8ymk/5KjE99gWuF8j2hK5hY=",
     "version": "187"
+  },
+  "system_cmds": {
+    "hash": "sha256-qFp9nkzsq9uQ7zoyfvO+3gvDlc7kaPvn6luvmO/Io30=",
+    "version": "970.0.4"
   }
 }
