From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnustep: move GNUstep packages to by-name
Date: Sat, 23 Dec 2023 23:15:23 +0000
Message-ID: <276395.patch.4d96ec04543a@nixpkgs.nixlore.dev>
In-Reply-To: <276395@nixpkgs.nixlore.dev>
References: <276395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276395/commits/4d96ec04543aa0885a5e12b86eb3ccfd93292c68
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used newScope before which doesn't work well if at all with overlays.
---
 pkgs/by-name/gn/gnustep-back/package.nix      |  54 +++
 .../by-name/gn/gnustep-base/fixup-paths.patch | 373 ++++++++++++++++++
 pkgs/by-name/gn/gnustep-base/package.nix      | 108 +++++
 pkgs/by-name/gn/gnustep-gui/fixup-all.patch   |  56 +++
 pkgs/by-name/gn/gnustep-gui/package.nix       |  44 +++
 pkgs/by-name/gn/gnustep-libobjc/package.nix   |  38 ++
 pkgs/by-name/gn/gnustep-make/GNUstep.conf     | 126 ++++++
 .../by-name/gn/gnustep-make/fixup-paths.patch | 197 +++++++++
 pkgs/by-name/gn/gnustep-make/package.nix      |  52 +++
 pkgs/by-name/gn/gnustep-make/setup-hook.sh    |  71 ++++
 .../gn/gnustep-systempreferences/package.nix  |  44 +++
 pkgs/by-name/go/gorm/package.nix              |  44 +++
 pkgs/by-name/gw/gworkspace/package.nix        |  51 +++
 pkgs/by-name/ow/owl-compositor/package.nix    |  14 +-
 pkgs/by-name/pi/pikopixel/package.nix         |  14 +-
 pkgs/by-name/pr/projectcenter/package.nix     |  55 +++
 pkgs/by-name/so/sogo/package.nix              |  20 +-
 pkgs/by-name/so/sope/package.nix              |  15 +-
 .../wr/wrapGNUstepAppsHook/package.nix        |   9 +
 .../wrapGNUstepAppsHook.sh                    |  96 +++++
 pkgs/desktops/gnustep/back/default.nix        |  36 --
 pkgs/desktops/gnustep/base/default.nix        | 103 -----
 pkgs/desktops/gnustep/base/fixup-paths.patch  | 373 ------------------
 pkgs/desktops/gnustep/default.nix             |  26 --
 pkgs/desktops/gnustep/gorm/default.nix        |  43 --
 pkgs/desktops/gnustep/gui/default.nix         |  42 --
 pkgs/desktops/gnustep/gui/fixup-all.patch     |  56 ---
 pkgs/desktops/gnustep/gworkspace/default.nix  |  49 ---
 pkgs/desktops/gnustep/libobjc2/default.nix    |  38 --
 pkgs/desktops/gnustep/make/GNUstep.conf       | 126 ------
 pkgs/desktops/gnustep/make/default.nix        |  49 ---
 pkgs/desktops/gnustep/make/fixup-paths.patch  | 197 ---------
 pkgs/desktops/gnustep/make/setup-hook.sh      |  71 ----
 .../gnustep/projectcenter/default.nix         |  55 ---
 .../gnustep/systempreferences/default.nix     |  43 --
 pkgs/desktops/gnustep/wrapGNUstepAppsHook.nix |   8 -
 pkgs/desktops/gnustep/wrapGNUstepAppsHook.sh  |  96 -----
 .../tools/analysis/hopper/default.nix         |   4 +-
 pkgs/tools/archivers/unar/default.nix         |   7 +-
 .../networking/openvpn/openvpn-auth-ldap.nix  |  10 +-
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   3 -
 42 files changed, 1467 insertions(+), 1450 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnustep-back/package.nix
 create mode 100644 pkgs/by-name/gn/gnustep-base/fixup-paths.patch
 create mode 100644 pkgs/by-name/gn/gnustep-base/package.nix
 create mode 100644 pkgs/by-name/gn/gnustep-gui/fixup-all.patch
 create mode 100644 pkgs/by-name/gn/gnustep-gui/package.nix
 create mode 100644 pkgs/by-name/gn/gnustep-libobjc/package.nix
 create mode 100644 pkgs/by-name/gn/gnustep-make/GNUstep.conf
 create mode 100644 pkgs/by-name/gn/gnustep-make/fixup-paths.patch
 create mode 100644 pkgs/by-name/gn/gnustep-make/package.nix
 create mode 100644 pkgs/by-name/gn/gnustep-make/setup-hook.sh
 create mode 100644 pkgs/by-name/gn/gnustep-systempreferences/package.nix
 create mode 100644 pkgs/by-name/go/gorm/package.nix
 create mode 100644 pkgs/by-name/gw/gworkspace/package.nix
 create mode 100644 pkgs/by-name/pr/projectcenter/package.nix
 create mode 100644 pkgs/by-name/wr/wrapGNUstepAppsHook/package.nix
 create mode 100644 pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
 delete mode 100644 pkgs/desktops/gnustep/back/default.nix
 delete mode 100644 pkgs/desktops/gnustep/base/default.nix
 delete mode 100644 pkgs/desktops/gnustep/base/fixup-paths.patch
 delete mode 100644 pkgs/desktops/gnustep/default.nix
 delete mode 100644 pkgs/desktops/gnustep/gorm/default.nix
 delete mode 100644 pkgs/desktops/gnustep/gui/default.nix
 delete mode 100644 pkgs/desktops/gnustep/gui/fixup-all.patch
 delete mode 100644 pkgs/desktops/gnustep/gworkspace/default.nix
 delete mode 100644 pkgs/desktops/gnustep/libobjc2/default.nix
 delete mode 100644 pkgs/desktops/gnustep/make/GNUstep.conf
 delete mode 100644 pkgs/desktops/gnustep/make/default.nix
 delete mode 100644 pkgs/desktops/gnustep/make/fixup-paths.patch
 delete mode 100644 pkgs/desktops/gnustep/make/setup-hook.sh
 delete mode 100644 pkgs/desktops/gnustep/projectcenter/default.nix
 delete mode 100644 pkgs/desktops/gnustep/systempreferences/default.nix
 delete mode 100644 pkgs/desktops/gnustep/wrapGNUstepAppsHook.nix
 delete mode 100644 pkgs/desktops/gnustep/wrapGNUstepAppsHook.sh

diff --git a/pkgs/by-name/gn/gnustep-back/package.nix b/pkgs/by-name/gn/gnustep-back/package.nix
new file mode 100644
index 000000000000..c36e773621bc
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-back/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  clangStdenv,
+  fetchzip,
+  cairo,
+  fontconfig,
+  freetype,
+  gnustep-base,
+  gnustep-gui,
+  gnustep-make,
+  libXft,
+  libXmu,
+  pkg-config,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "gnustep-back";
+  version = "0.31.0";
+
+  src = fetchzip {
+    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-back-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-CjcoXlKiPVPJMOdrBKjxiNauTZvLcId5Lb8DzbgBbBg=";
+  };
+
+  nativeBuildInputs = [
+    gnustep-make
+    pkg-config
+    wrapGNUstepAppsHook
+  ];
+
+  buildInputs = [
+    cairo
+    fontconfig
+    freetype
+    gnustep-base
+    gnustep-gui
+    libXft
+    libXmu
+  ];
+
+  meta = {
+    description = "Generic backend for GNUstep";
+    mainProgram = "gpbs";
+    homepage = "https://gnustep.github.io/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [
+      ashalkhakov
+      dblsaiko
+      matthewbauer
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/gn/gnustep-base/fixup-paths.patch b/pkgs/by-name/gn/gnustep-base/fixup-paths.patch
new file mode 100644
index 000000000000..fa28412dbf62
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-base/fixup-paths.patch
@@ -0,0 +1,373 @@
+diff -r -u gnustep-base-1.24.7/Makefile.postamble gnustep-base-1.24.7.patched/Makefile.postamble
+--- gnustep-base-1.24.7/Makefile.postamble	2011-07-15 19:53:45.000000000 +0600
++++ gnustep-base-1.24.7.patched/Makefile.postamble	2014-11-29 22:25:07.000000000 +0600
+@@ -38,13 +38,13 @@
+ # Things to do after compiling
+ # after-all::
+ 
+-$(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional:
+-	$(ECHO_CREATING)$(MKDIRS) $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional$(END_ECHO)
++$(DESTDIR_GNUSTEP_MAKEFILES)/Additional:
++	$(ECHO_CREATING)$(MKDIRS) $(DESTDIR_GNUSTEP_MAKEFILES)/Additional$(END_ECHO)
+ 
+ # Things to do before installing
+-before-install:: $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional
++before-install:: $(DESTDIR_GNUSTEP_MAKEFILES)/Additional
+ 	$(ECHO_NOTHING)$(INSTALL_DATA) base.make \
+-	    $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional/base.make$(END_ECHO)
++	    $(DESTDIR_GNUSTEP_MAKEFILES)/Additional/base.make$(END_ECHO)
+ 
+ # Things to do after installing
+ # after-install::
+@@ -54,7 +54,7 @@
+ 
+ # Things to do after uninstalling
+ after-uninstall::
+-	$(ECHO_NOTHING)rm -f $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional/base.make$(END_ECHO)
++	$(ECHO_NOTHING)rm -f $(DESTDIR_GNUSTEP_MAKEFILES)/Additional/base.make$(END_ECHO)
+ 
+ # Things to do before cleaning
+ # before-clean::
+diff -r -u gnustep-base-1.24.7/Source/NSPathUtilities.m gnustep-base-1.24.7.patched/Source/NSPathUtilities.m
+--- gnustep-base-1.24.7/Source/NSPathUtilities.m	2014-01-14 13:21:10.000000000 +0600
++++ gnustep-base-1.24.7.patched/Source/NSPathUtilities.m	2015-01-25 13:59:37.000000000 +0600
+@@ -153,16 +153,27 @@
+ static NSString *gnustepLocalUsersDir = nil;
+ 
+ static NSString *gnustepSystemApps = nil;
++static NSArray *gnustepSystemAppsNix = nil;
+ static NSString *gnustepSystemAdminApps = nil;
++static NSArray *gnustepSystemAdminAppsNix = nil;
+ static NSString *gnustepSystemWebApps = nil;
++static NSArray *gnustepSystemWebAppsNix = nil;
+ static NSString *gnustepSystemTools = nil;
++static NSArray *gnustepSystemToolsNix = nil;
+ static NSString *gnustepSystemAdminTools = nil;
++static NSArray *gnustepSystemAdminToolsNix = nil;
+ static NSString *gnustepSystemLibrary = nil;
++static NSArray *gnustepSystemLibraryNix = nil;
+ static NSString *gnustepSystemLibraries = nil;
++static NSArray *gnustepSystemLibrariesNix = nil;
+ static NSString *gnustepSystemHeaders = nil;
++static NSArray *gnustepSystemHeadersNix = nil;
+ static NSString *gnustepSystemDocumentation = nil;
++static NSArray *gnustepSystemDocumentationNix = nil;
+ static NSString *gnustepSystemDocumentationInfo = nil;
++static NSArray *gnustepSystemDocumentationInfoNix = nil;
+ static NSString *gnustepSystemDocumentationMan = nil;
++static NSArray *gnustepSystemDocumentationManNix = nil;
+ 
+ static NSString *gnustepNetworkApps = nil;
+ static NSString *gnustepNetworkAdminApps = nil;
+@@ -258,6 +269,18 @@
+     }\
+ })
+ 
++/* Like ASSIGN_PATH, but permits multiple components in a path
++ */
++#define ASSIGN_PATH_NIX(var, dictionary, key) ({\
++  id val = getPathConfigNix(dictionary, key);\
++  if (val != nil)\
++    {\
++      RELEASE(var);\
++      var = RETAIN(val);\
++      [dictionary removeObjectForKey: key];\
++    }\
++})
++
+ /* Like ASSIGN_PATH(), but permits the result to be a relative path as that
+  * is what we normally use (the path is within the user's home directory).
+  */
+@@ -368,7 +391,7 @@
+ /* Get a full path string */
+ static inline NSString *
+ getPath(NSString *path)
+-{
++{  
+   if ([path hasPrefix: @"./"] == YES)
+     {
+       path = [gnustepConfigPath stringByAppendingPathComponent:
+@@ -383,6 +406,33 @@
+   return path;
+ }
+ 
++static inline NSArray *
++getPathConfigNix(NSDictionary *dict, NSString *key)
++{
++  NSArray *res = nil;
++  NSMutableArray *paths = nil;
++  NSString *path;
++#if defined(__MINGW_)
++  NSString *sep = @";";
++#else
++  NSString *sep = @":";
++#endif
++
++  path = [dict objectForKey: key];
++  if (path != nil)
++    {
++      if ([path rangeOfString:sep].location != NSNotFound)
++	{
++	  res = [path componentsSeparatedByString:sep];
++	}
++      else
++	{
++	  res = [[NSArray alloc] initWithObjects:path, nil];
++	}
++    }
++  return res;
++}
++
+ /* Get a full path string from a dictionary */
+ static inline NSString *
+ getPathConfig(NSDictionary *dict, NSString *key)
+@@ -468,6 +518,29 @@
+   ASSIGN_PATH(gnustepSystemDocumentationInfo, c,
+     @"GNUSTEP_SYSTEM_DOC_INFO");
+ 
++  ASSIGN_PATH_NIX(gnustepSystemAppsNix, c,
++    @"NIX_GNUSTEP_SYSTEM_APPS");
++  ASSIGN_PATH_NIX(gnustepSystemAdminAppsNix, c,
++    @"NIX_GNUSTEP_SYSTEM_ADMIN_APPS");
++  ASSIGN_PATH_NIX(gnustepSystemWebAppsNix, c,
++    @"NIX_GNUSTEP_SYSTEM_WEB_APPS");
++  ASSIGN_PATH_NIX(gnustepSystemToolsNix, c,
++    @"NIX_GNUSTEP_SYSTEM_TOOLS");
++  ASSIGN_PATH_NIX(gnustepSystemAdminToolsNix, c,
++    @"NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS");
++  ASSIGN_PATH_NIX(gnustepSystemLibraryNix, c,
++    @"NIX_GNUSTEP_SYSTEM_LIBRARY");
++  ASSIGN_PATH_NIX(gnustepSystemLibrariesNix, c,
++    @"NIX_GNUSTEP_SYSTEM_LIBRARIES");
++  ASSIGN_PATH_NIX(gnustepSystemHeadersNix, c,
++    @"NIX_GNUSTEP_SYSTEM_HEADERS");
++  ASSIGN_PATH_NIX(gnustepSystemDocumentationNix, c,
++    @"NIX_GNUSTEP_SYSTEM_DOC");
++  ASSIGN_PATH_NIX(gnustepSystemDocumentationManNix, c,
++    @"NIX_GNUSTEP_SYSTEM_DOC_MAN");
++  ASSIGN_PATH_NIX(gnustepSystemDocumentationInfoNix, c,
++    @"NIX_GNUSTEP_SYSTEM_DOC_INFO");
++
+   ASSIGN_PATH(gnustepNetworkApps, c,
+     @"GNUSTEP_NETWORK_APPS");
+   ASSIGN_PATH(gnustepNetworkAdminApps, c,
+@@ -1235,6 +1308,18 @@
+   DESTROY(gnustepSystemDocumentationMan);
+   DESTROY(gnustepSystemDocumentationInfo);
+ 
++  DESTROY(gnustepSystemAppsNix);
++  DESTROY(gnustepSystemAdminAppsNix);
++  DESTROY(gnustepSystemWebAppsNix);
++  DESTROY(gnustepSystemToolsNix);
++  DESTROY(gnustepSystemAdminToolsNix);
++  DESTROY(gnustepSystemLibraryNix);
++  DESTROY(gnustepSystemLibrariesNix);
++  DESTROY(gnustepSystemHeadersNix);
++  DESTROY(gnustepSystemDocumentationNix);
++  DESTROY(gnustepSystemDocumentationManNix);
++  DESTROY(gnustepSystemDocumentationInfoNix);
++
+   DESTROY(gnustepNetworkApps);
+   DESTROY(gnustepNetworkAdminApps);
+   DESTROY(gnustepNetworkWebApps);
+@@ -2183,6 +2268,27 @@
+   if ([add_dir length] > 0 && [paths containsObject: add_dir] == NO) \
+     [paths addObject: add_dir]; \
+ }
++#define ADD_PATH_NIX(mask, base_dirs, add_dir) \
++if ((domainMask & mask) && (base_dirs != nil)) \
++{ \
++  NSEnumerator *e = [base_dirs objectEnumerator]; \
++  NSString *dir = nil; \
++  while (dir = [e nextObject]) { \
++    path = [dir stringByAppendingPathComponent: add_dir]; \
++    if ([path length] > 0 && [paths containsObject: path] == NO) \
++      [paths addObject: path]; \
++  } \
++}
++#define ADD_PLATFORM_PATH_NIX(mask, add_dirs) \
++if ((domainMask & mask) && (add_dirs != nil)) \
++{ \
++  NSEnumerator *e = [add_dirs objectEnumerator]; \
++  NSString *dir = nil; \
++  while (dir = [e nextObject]) { \
++    if ([dir length] > 0 && [paths containsObject: dir] == NO) \
++      [paths addObject:dir]; \
++  } \
++}
+ 
+   switch (directoryKey)
+     {
+@@ -2191,11 +2297,13 @@
+ 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserApps);
+ 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalApps);
+ 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkApps);
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAppsNix);
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemApps);
+ 
+ 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserAdminApps);
+ 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalAdminApps);
+ 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkAdminApps);
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminAppsNix);
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemAdminApps);
+ 	}
+ 	break;
+@@ -2205,6 +2313,7 @@
+ 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserApps);
+ 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalApps);
+ 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkApps);
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAppsNix);
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemApps);
+ 	}
+ 	break;
+@@ -2214,6 +2323,7 @@
+ 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserApps);
+ 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalApps);
+ 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkApps);
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAppsNix);
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemApps);
+ 
+ 	  /* I imagine if ever wanted a separate Demo directory, the
+@@ -2231,6 +2341,7 @@
+ 
+       case NSCoreServicesDirectory:
+ 	{
++	  ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix, @"CoreServices");
+ 	  ADD_PATH(NSSystemDomainMask, gnustepSystemLibrary, @"CoreServices");
+ 	}
+ 	break;
+@@ -2248,6 +2359,7 @@
+ 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserApps);
+ 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalApps);
+ 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkApps);
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAppsNix);
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemApps);
+ 	}
+ 	break;
+@@ -2257,6 +2369,7 @@
+ 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserAdminApps);
+ 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalAdminApps);
+ 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkAdminApps);
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminAppsNix);
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemAdminApps);
+ 	}
+ 	break;
+@@ -2266,6 +2379,7 @@
+ 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserLibrary);
+ 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalLibrary);
+ 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkLibrary);
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix);
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemLibrary);
+ 	}
+ 	break;
+@@ -2281,6 +2395,7 @@
+ 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserLibrary);
+ 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalLibrary);
+ 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkLibrary);
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix);
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemLibrary);
+ 	}
+ 	break;
+@@ -2418,6 +2533,7 @@
+ 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserDocumentation);
+ 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalDocumentation);
+ 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkDocumentation);
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemDocumentationNix);
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemDocumentation);
+ 	}
+ 	break;
+@@ -2449,6 +2565,7 @@
+ 	  ADD_PATH(NSUserDomainMask, gnustepUserLibrary, @"Caches");
+ 	  ADD_PATH(NSLocalDomainMask, gnustepLocalLibrary, @"Caches");
+ 	  ADD_PATH(NSNetworkDomainMask, gnustepNetworkLibrary, @"Caches");
++	  ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix, @"Caches");
+ 	  ADD_PATH(NSSystemDomainMask, gnustepSystemLibrary, @"Caches");
+ 	}
+ 	break;
+@@ -2460,6 +2577,8 @@
+ 	    @"ApplicationSupport");
+ 	  ADD_PATH(NSNetworkDomainMask, gnustepNetworkLibrary,
+ 	    @"ApplicationSupport");
++	  ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix,
++            @"ApplicationSupport");
+ 	  ADD_PATH(NSSystemDomainMask, gnustepSystemLibrary,
+ 	    @"ApplicationSupport");
+ 	}
+@@ -2471,6 +2590,7 @@
+ 	  ADD_PATH(NSUserDomainMask, gnustepUserLibrary, @"Frameworks");
+ 	  ADD_PATH(NSLocalDomainMask, gnustepLocalLibrary, @"Frameworks");
+ 	  ADD_PATH(NSNetworkDomainMask, gnustepNetworkLibrary, @"Frameworks");
++	  ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix, @"Frameworks");
+ 	  ADD_PATH(NSSystemDomainMask, gnustepSystemLibrary, @"Frameworks");
+ 	}
+ 	break;
+@@ -2480,6 +2600,7 @@
+ 	  ADD_PATH(NSUserDomainMask, gnustepUserLibrary, @"Fonts");
+ 	  ADD_PATH(NSLocalDomainMask, gnustepLocalLibrary, @"Fonts");
+ 	  ADD_PATH(NSNetworkDomainMask, gnustepNetworkLibrary, @"Fonts");
++	  ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix, @"Fonts");
+ 	  ADD_PATH(NSSystemDomainMask, gnustepSystemLibrary, @"Fonts");
+ 	}
+ 	break;
+@@ -2518,6 +2639,12 @@
+ 	  if (part)
+ 	    ADD_PATH(NSNetworkDomainMask, gnustepNetworkLibraries, part);
+ 
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemLibrariesNix);
++	  if (full)
++	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibrariesNix, full);
++	  if (part)
++	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibrariesNix, part);	  
++
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemLibraries);
+ 	  if (full)
+ 	    ADD_PATH(NSSystemDomainMask, gnustepSystemLibraries, full);
+@@ -2560,6 +2687,12 @@
+ 	  if (part)
+ 	    ADD_PATH(NSNetworkDomainMask, gnustepNetworkTools, part);
+ 
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemToolsNix);
++	  if (full)
++	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemToolsNix, full);
++	  if (part)
++	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemToolsNix, part);
++
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemTools);
+ 	  if (full)
+ 	    ADD_PATH(NSSystemDomainMask, gnustepSystemTools, full);
+@@ -2602,6 +2735,18 @@
+ 	  if (part)
+ 	    ADD_PATH(NSNetworkDomainMask, gnustepNetworkAdminTools, part);
+ 
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix);
++	  if (full)
++	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix, full);
++	  if (part)
++	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix, part);
++
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix);
++	  if (full)
++	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix, full);
++	  if (part)
++	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix, part);
++	  
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemAdminTools);
+ 	  if (full)
+ 	    ADD_PATH(NSSystemDomainMask, gnustepSystemAdminTools, full);
+@@ -2615,6 +2760,7 @@
+ 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserWebApps);
+ 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalWebApps);
+ 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkWebApps);
++	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemWebAppsNix);
+ 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemWebApps);
+ 	}
+ 	break;
+@@ -2622,6 +2768,8 @@
+ 
+ #undef ADD_PATH
+ #undef ADD_PLATFORM_PATH
++#undef ADD_PATH_NIX
++#undef ADD_PLATFORM_PATH_NIX
+ 
+   count = [paths count];
+   for (i = 0; i < count; i++)
diff --git a/pkgs/by-name/gn/gnustep-base/package.nix b/pkgs/by-name/gn/gnustep-base/package.nix
new file mode 100644
index 000000000000..7ce14203aad5
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-base/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  clangStdenv,
+  fetchpatch,
+  fetchzip,
+  aspell,
+  audiofile,
+  binutils-unwrapped,
+  cups,
+  giflib,
+  gmp,
+  gnustep-libobjc,
+  gnustep-make,
+  gnutls,
+  icu,
+  libffi,
+  libgcrypt,
+  libiberty,
+  libiconv,
+  libjpeg,
+  libpng,
+  libtiff,
+  libxml2,
+  libxslt,
+  pkg-config,
+  portaudio,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "gnustep-base";
+  version = "1.29.0";
+
+  src = fetchzip {
+    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-base-${finalAttrs.version}.tar.gz";
+    hash = "sha256-4fjdsLBsYEDxLOFrq17dKii2sLKvOaFCu0cw3qQtM5U=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  nativeBuildInputs = [
+    gnustep-make
+    pkg-config
+    wrapGNUstepAppsHook
+  ];
+
+  propagatedBuildInputs = [
+    aspell
+    audiofile
+    binutils-unwrapped
+    cups
+    giflib
+    gmp
+    gnustep-libobjc
+    gnutls
+    icu
+    libffi
+    libgcrypt
+    libiberty
+    libiconv
+    libjpeg
+    libpng
+    libtiff
+    libxml2
+    libxslt
+    portaudio
+  ];
+
+  patches = [
+    ./fixup-paths.patch
+    # https://github.com/gnustep/libs-base/issues/212 / https://www.sogo.nu/bugs/view.php?id=5416#c15585
+    (fetchpatch {
+      url = "https://github.com/gnustep/libs-base/commit/bd5f2909e6edc8012a0a6e44ea1402dfbe1353a4.patch";
+      revert = true;
+      sha256 = "02awigkbhqa60hfhqfh2wjsa960y3q6557qck1k2l231piz2xasa";
+    })
+    # https://github.com/gnustep/libs-base/issues/294
+    (fetchpatch {
+      url = "https://github.com/gnustep/libs-base/commit/37913d006d96a6bdcb963f4ca4889888dcce6094.patch";
+      sha256 = "PyOmzRIirSKG5SQY+UwD6moCidPb8PXCx3aFgfwxsXE=";
+    })
+    # https://github.com/gnustep/libs-base/pull/334
+    (fetchpatch {
+      url = "https://github.com/gnustep/libs-base/commit/b4feee311f2beaf499a5742967213f523de30f16.patch";
+      excludes = [ "ChangeLog" ];
+      hash = "sha256-r0qpxjpEM6y+F/gju6JhpDNxnFJNHFG/mt3NmC1hWrs=";
+    })
+  ];
+
+  meta = {
+    changelog = "https://github.com/gnustep/libs-base/releases/tag/base-${
+      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }";
+    description = "Implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa";
+    homepage = "https://gnustep.github.io/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [
+      ashalkhakov
+      dblsaiko
+      matthewbauer
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/gn/gnustep-gui/fixup-all.patch b/pkgs/by-name/gn/gnustep-gui/fixup-all.patch
new file mode 100644
index 000000000000..4b412db409ae
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-gui/fixup-all.patch
@@ -0,0 +1,56 @@
+diff -r -u gnustep-gui-0.24.0/GNUmakefile.postamble gnustep-gui-0.24.0.patched/GNUmakefile.postamble
+--- gnustep-gui-0.24.0/GNUmakefile.postamble	2010-05-17 22:38:59.000000000 +0600
++++ gnustep-gui-0.24.0.patched/GNUmakefile.postamble	2014-12-01 13:44:05.000000000 +0600
+@@ -40,20 +40,20 @@
+ # The following rule is important mainly for packaging, because in that case 
+ # you install into a fake system tree, and the directory is not there.
+ #
+-$(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional:
+-	$(MKDIRS) $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional
++$(DESTDIR_GNUSTEP_MAKEFILES)/Additional:
++	$(MKDIRS) $(DESTDIR_GNUSTEP_MAKEFILES)/Additional
+ 
+ # Things to do before installing
+-before-install:: $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional
++before-install:: $(DESTDIR_GNUSTEP_MAKEFILES)/Additional
+ 	$(INSTALL_DATA) gui.make \
+-	   $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional/gui.make
++	   $(DESTDIR_GNUSTEP_MAKEFILES)/Additional/gui.make
+ 
+ # Things to do after installing
+ # after-install::
+ 
+ # Things to do before uninstalling
+  before-uninstall::
+-	rm -f $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional/gui.make
++	rm -f $(DESTDIR_GNUSTEP_MAKEFILES)/Additional/gui.make
+ 
+ # Things to do after uninstalling
+ # after-uninstall::
+diff -r -u gnustep-gui-0.24.0/TextConverters/RTF/GNUmakefile.preamble gnustep-gui-0.24.0.patched/TextConverters/RTF/GNUmakefile.preamble
+--- gnustep-gui-0.24.0/TextConverters/RTF/GNUmakefile.preamble	2008-06-10 10:01:49.000000000 +0600
++++ gnustep-gui-0.24.0.patched/TextConverters/RTF/GNUmakefile.preamble	2014-12-01 13:02:11.000000000 +0600
+@@ -49,7 +49,7 @@
+ ADDITIONAL_INCLUDE_DIRS +=-I../../Headers/Additions -I../../Headers
+ 
+ # Additional LDFLAGS to pass to the linker
+-#ADDITIONAL_LDFLAGS += 
++ADDITIONAL_LDFLAGS += -lgnustep-gui
+ 
+ # Additional library directories the linker should search
+ ADDITIONAL_LIB_DIRS += -L../../Source/$(GNUSTEP_OBJ_DIR)
+diff -r -u gnustep-gui-0.24.0/Tools/GNUmakefile.preamble gnustep-gui-0.24.0.patched/Tools/GNUmakefile.preamble
+--- gnustep-gui-0.24.0/Tools/GNUmakefile.preamble	2006-02-22 12:43:48.000000000 +0600
++++ gnustep-gui-0.24.0.patched/Tools/GNUmakefile.preamble	2014-12-01 12:52:41.000000000 +0600
+@@ -32,9 +32,11 @@
+ ADDITIONAL_LIB_DIRS += -L../Source/$(GNUSTEP_OBJ_DIR) -L../Model/$(GNUSTEP_OBJ_DIR)
+ 
+ # Additional libraries when linking tools
++make_services_TOOL_LIBS += -lgnustep-base
+ gpbs_TOOL_LIBS += -lgnustep-gui $(SYSTEM_LIBS)
+ set_show_service_TOOL_LIBS += -lgnustep-gui $(SYSTEM_LIBS)
+ gopen_TOOL_LIBS += -lgnustep-gui $(SYSTEM_LIBS)
++gclose_TOOL_LIBS += -lgnustep-base
+ gcloseall_TOOL_LIBS += -lgnustep-gui $(SYSTEM_LIBS)
+ GSspell_TOOL_LIBS += $(ADDITIONAL_DEPENDS)
+ 
diff --git a/pkgs/by-name/gn/gnustep-gui/package.nix b/pkgs/by-name/gn/gnustep-gui/package.nix
new file mode 100644
index 000000000000..a4a7208b94e7
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-gui/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  clangStdenv,
+  fetchzip,
+  gnustep-base,
+  gnustep-make,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  version = "0.31.1";
+  pname = "gnustep-gui";
+
+  src = fetchzip {
+    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-gui-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-+4XEJ6PKpantbIbyNroFMaNBTFffkuW/ajSocGQO9Mo=";
+  };
+
+  nativeBuildInputs = [
+    gnustep-make
+    wrapGNUstepAppsHook
+  ];
+
+  buildInputs = [ gnustep-base ];
+
+  patches = [
+    ./fixup-all.patch
+  ];
+
+  meta = {
+    changelog = "https://github.com/gnustep/libs-gui/releases/tag/gui-${
+      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }";
+    description = "GUI class library of GNUstep";
+    homepage = "https://gnustep.github.io/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [
+      ashalkhakov
+      dblsaiko
+      matthewbauer
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/gn/gnustep-libobjc/package.nix b/pkgs/by-name/gn/gnustep-libobjc/package.nix
new file mode 100644
index 000000000000..3ab7e7ace001
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-libobjc/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  cmake,
+  robin-map,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "gnustep-libobjc";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "gnustep";
+    repo = "libobjc2";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+NP214bbisk7dCFAHaxnhNOfC/0bZLp8Dd2A9F2vK+s=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ robin-map ];
+
+  cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" ];
+
+  meta = with lib; {
+    broken = clangStdenv.hostPlatform.isDarwin;
+    description = "Objective-C runtime for use with GNUstep";
+    homepage = "https://gnustep.github.io/";
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [
+      ashalkhakov
+      dblsaiko
+      matthewbauer
+    ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/gn/gnustep-make/GNUstep.conf b/pkgs/by-name/gn/gnustep-make/GNUstep.conf
new file mode 100644
index 000000000000..f4e0e3b81629
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-make/GNUstep.conf
@@ -0,0 +1,126 @@
+# These GNUSTEP_*_ROOT variables are obsolete, and will be removed.
+#GNUSTEP_SYSTEM_ROOT=/nix/store/ky64z3j9l18wjcssb9pxnc792ihh3bvw-gnustep-make-2.6.6/System
+#GNUSTEP_LOCAL_ROOT=/nix/store/ky64z3j9l18wjcssb9pxnc792ihh3bvw-gnustep-make-2.6.6/Local
+#GNUSTEP_NETWORK_ROOT=/nix/store/ky64z3j9l18wjcssb9pxnc792ihh3bvw-gnustep-make-2.6.6/Network
+
+# The name of the user config file.  This file can override
+# some settings in this file.  Usually used by users that want
+# to install things into their GNUstep user domain and/or have
+# many such domains.
+GNUSTEP_USER_CONFIG_FILE=.GNUstep.conf
+
+# The name of the user directory, if any.  This is obsolete,
+# and will be removed.
+GNUSTEP_USER_DIR=GNUstep
+
+# The name of the user directory where defaults (eg, preferences) are
+# stored.  If it does not start with a '/', it will be considered
+# relative to the user home directory.
+GNUSTEP_USER_DEFAULTS_DIR=GNUstep/Defaults
+
+
+# This is where the gnustep-make Makefiles are installed.
+# Traditionally, this is /usr/GNUstep/System/Library/Makefiles
+GNUSTEP_MAKEFILES=@gnustepMakefiles@
+
+# This is where the user home directories are.  Only used to provide
+# NSUserDirectory in gnustep-base.  Never used anywhere else.
+GNUSTEP_SYSTEM_USERS_DIR=/home
+GNUSTEP_NETWORK_USERS_DIR=/home
+GNUSTEP_LOCAL_USERS_DIR=/home
+
+
+# This is where System GUI Applications get installed.
+# Traditionally it is /usr/GNUstep/System/Applications.
+GNUSTEP_SYSTEM_APPS=@systemApps@
+
+# This is where System GUI Applications that only the
+# Administrator can use get installed.
+# Traditionally it is /usr/GNUstep/System/Applications/Admin.
+GNUSTEP_SYSTEM_ADMIN_APPS=@systemAdminApps@
+
+# This is where System Web Applications (GSWeb, SOPE) get
+# installed.
+# Traditionally it is /usr/GNUstep/System/Library/WebApplications.
+GNUSTEP_SYSTEM_WEB_APPS=@systemWebApps@
+
+# This is where System Command-Line Tools get installed.
+# Traditionally it is /usr/GNUstep/System/Tools.
+GNUSTEP_SYSTEM_TOOLS=@systemTools@
+
+# This is where System Command-Line Tools that only the
+# Administrator can use get installed.  Important: this
+# should not be in the PATH of normal users.
+# Traditionally it is /usr/GNUstep/System/Tools/Admin.
+GNUSTEP_SYSTEM_ADMIN_TOOLS=@systemAdminTools@
+
+# This is where System resources get installed.  This directory will
+# contain a lot of executable code since *step traditionally likes to
+# bundle executables and resources together.
+# Traditionally it is /usr/GNUstep/System/Library.
+GNUSTEP_SYSTEM_LIBRARY=@systemLibrary@
+
+# This is where System headers get installed.  They are the
+# library .h headers.
+# Traditionally it is /usr/GNUstep/System/Library/Headers.
+GNUSTEP_SYSTEM_HEADERS=@systemHeaders@
+
+# This is where System libraries get installed.  By libraries we mean
+# the shared/static object files that you can link into programs.
+# Traditionally it is /usr/GNUstep/System/Library/Libraries.
+GNUSTEP_SYSTEM_LIBRARIES=@systemLibraries@
+
+# This is where System documentation get installed.  This is known
+# not to contain any executable, so we keep it separate.
+# Traditionally it is /usr/GNUstep/System/Library/Documentation.
+GNUSTEP_SYSTEM_DOC=@systemDoc@
+
+# This is where System man pages get installed.
+# Traditionally it is /usr/GNUstep/System/Library/Documentation/man.
+GNUSTEP_SYSTEM_DOC_MAN=@systemDocMan@
+
+# This is where System info pages get installed.
+# Traditionally it is /usr/GNUstep/System/Library/Documentation/info.
+GNUSTEP_SYSTEM_DOC_INFO=@systemDocInfo@
+
+
+GNUSTEP_NETWORK_APPS=@systemApps@
+GNUSTEP_NETWORK_ADMIN_APPS=@systemAdminApps@
+GNUSTEP_NETWORK_WEB_APPS=@systemWebApps@
+GNUSTEP_NETWORK_TOOLS=@systemTools@
+GNUSTEP_NETWORK_ADMIN_TOOLS=@systemAdminTools@
+GNUSTEP_NETWORK_LIBRARY=@systemLibrary@
+GNUSTEP_NETWORK_HEADERS=@systemHeaders@
+GNUSTEP_NETWORK_LIBRARIES=@systemLibraries@
+GNUSTEP_NETWORK_DOC=@systemDoc@
+GNUSTEP_NETWORK_DOC_MAN=@systemDocMan@
+GNUSTEP_NETWORK_DOC_INFO=@systemDocInfo@
+
+GNUSTEP_LOCAL_APPS=@systemApps@
+GNUSTEP_LOCAL_ADMIN_APPS=@systemAdminApps@
+GNUSTEP_LOCAL_WEB_APPS=@systemWebApps@
+GNUSTEP_LOCAL_TOOLS=@systemTools@
+GNUSTEP_LOCAL_ADMIN_TOOLS=@systemAdminTools@
+GNUSTEP_LOCAL_LIBRARY=@systemLibrary@
+GNUSTEP_LOCAL_HEADERS=@systemHeaders@
+GNUSTEP_LOCAL_LIBRARIES=@systemLibraries@
+GNUSTEP_LOCAL_DOC=@systemDoc@
+GNUSTEP_LOCAL_DOC_MAN=@systemDocMan@
+GNUSTEP_LOCAL_DOC_INFO=@systemDocInfo@
+
+# Important: settings in the User should normally be relative paths,
+# and will be interpreted as relative to the user's directory.  This
+# allows each user to have their own domain to install things.  You
+# can set them to be absolute, mostly if you want to disable them
+# by setting them equal to the ones in the Network domain.
+GNUSTEP_USER_DIR_APPS=GNUstep/Applications
+GNUSTEP_USER_DIR_ADMIN_APPS=GNUstep/Applications/Admin
+GNUSTEP_USER_DIR_WEB_APPS=GNUstep/WebApplications
+GNUSTEP_USER_DIR_TOOLS=GNUstep/Tools
+GNUSTEP_USER_DIR_ADMIN_TOOLS=GNUstep/Tools/Admin
+GNUSTEP_USER_DIR_LIBRARY=GNUstep/Library
+GNUSTEP_USER_DIR_HEADERS=GNUstep/Library/Headers
+GNUSTEP_USER_DIR_LIBRARIES=GNUstep/Library/Libraries
+GNUSTEP_USER_DIR_DOC=GNUstep/Library/Documentation
+GNUSTEP_USER_DIR_DOC_MAN=GNUstep/Library/Documentation/man
+GNUSTEP_USER_DIR_DOC_INFO=GNUstep/Library/Documentation/info
diff --git a/pkgs/by-name/gn/gnustep-make/fixup-paths.patch b/pkgs/by-name/gn/gnustep-make/fixup-paths.patch
new file mode 100644
index 000000000000..b5eb093ad964
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-make/fixup-paths.patch
@@ -0,0 +1,197 @@
+diff -r -u gnustep-make-2.6.6/common.make gnustep-make-2.6.6.patched/common.make
+--- gnustep-make-2.6.6/common.make	2013-03-04 17:21:55.000000000 +0600
++++ gnustep-make-2.6.6.patched/common.make	2015-01-18 14:36:25.000000000 +0600
+@@ -135,7 +135,9 @@
+ endif
+ # Then include makefiles with flags/config options installed by the 
+ # libraries themselves
+--include $(GNUSTEP_MAKEFILES)/Additional/*.make
++ifneq ($(NIX_GNUSTEP_MAKEFILES_ADDITIONAL),)
++include $(NIX_GNUSTEP_MAKEFILES_ADDITIONAL)
++endif
+ 
+ #
+ # Determine target specific settings
+diff -r -u gnustep-make-2.6.6/GNUmakefile.in gnustep-make-2.6.6.patched/GNUmakefile.in
+--- gnustep-make-2.6.6/GNUmakefile.in	2013-09-20 12:13:15.000000000 +0600
++++ gnustep-make-2.6.6.patched/GNUmakefile.in	2014-12-07 20:35:27.000000000 +0600
+@@ -173,7 +173,6 @@
+ 		"$(makedir)/$(GNUSTEP_TARGET_CPU)" \
+ 		"$(makedir)/$(GNUSTEP_TARGET_DIR)" \
+ 		"$(makedir)/$(GNUSTEP_TARGET_LDIR)" \
+-		"$(makedir)/Additional" \
+ 		"$(makedir)/Auxiliary" \
+ 		"$(makedir)/Master" \
+ 		"$(makedir)/Instance" \
+@@ -314,7 +313,6 @@
+ 	-rmdir "$(makedir)/Instance"
+ 	-rmdir "$(makedir)/Master"
+ 	-rmdir "$(makedir)/Auxiliary"
+-	-rmdir "$(makedir)/Additional"
+ 	-rmdir "$(makedir)/$(GNUSTEP_TARGET_LDIR)"
+ 	-rmdir "$(makedir)/$(GNUSTEP_TARGET_DIR)"
+ 	-rmdir "$(makedir)/$(GNUSTEP_TARGET_CPU)"
+diff -r -u gnustep-make-2.6.6/gnustep-config.in gnustep-make-2.6.6.patched/gnustep-config.in
+--- gnustep-make-2.6.6/gnustep-config.in	2013-07-02 16:06:24.000000000 +0600
++++ gnustep-make-2.6.6.patched/gnustep-config.in	2014-12-09 21:29:49.000000000 +0600
+@@ -66,6 +66,7 @@
+     echo "    --variable=OBJCXX"
+     echo "    --variable=GNUMAKE"
+     echo "    --variable=GNUSTEP_MAKEFILES"
++    echo "    --variable=NIX_GNUSTEP_MAKEFILES_ADDITIONAL"
+     echo "    --variable=GNUSTEP_USER_DEFAULTS_DIR"
+     echo "    --variable=GNUSTEP_HOST"
+     echo "    --variable=GNUSTEP_HOST_CPU"
+@@ -153,6 +154,8 @@
+ 
+ export GNUSTEP_MAKEFILES
+ 
++export NIX_GNUSTEP_MAKEFILES_ADDITIONAL
++
+ #
+ # If all they want to know if GNUSTEP_MAKEFILES or anything that
+ # we can compute only using GNUSTEP_MAKEFILES, we can print it out
+@@ -168,6 +171,8 @@
+               exit 0;;
+   --variable=GNUSTEP_MAKEFILES) echo "$GNUSTEP_MAKEFILES"
+               exit 0;;
++  --variable=NIX_GNUSTEP_MAKEFILES_ADDITIONAL) echo "$NIX_GNUSTEP_MAKEFILES_ADDITIONAL"
++              exit 0;;
+   --variable=GNUMAKE) echo "@GNUMAKE@"
+               exit 0;;
+   --debug-flags) @GNUMAKE@ -s -f "$GNUSTEP_MAKEFILES/empty.make" print-gnustep-make-objc-flags quiet=yes debug=yes 2>/dev/null
+Only in gnustep-make-2.6.6.patched: gnustep-config.in~
+diff -r -u gnustep-make-2.6.6/GNUstep.csh.in gnustep-make-2.6.6.patched/GNUstep.csh.in
+--- gnustep-make-2.6.6/GNUstep.csh.in	2011-05-03 13:40:10.000000000 +0600
++++ gnustep-make-2.6.6.patched/GNUstep.csh.in	2014-12-09 20:14:05.000000000 +0600
+@@ -130,6 +130,10 @@
+   setenv GNUSTEP_MAKEFILES "@GNUSTEP_MAKEFILES@"
+ endif
+ 
++if ( ! ${?NIX_GNUSTEP_MAKEFILES_ADDITIONAL} ) then
++  setenv NIX_GNUSTEP_MAKEFILES_ADDITIONAL "@NIX_GNUSTEP_MAKEFILES_ADDITIONAL@"
++endif
++
+ if ( "${GNUSTEP_MAKE_STRICT_V2_MODE}" == "yes" ) then
+   unsetenv GNUSTEP_USER_DIR
+   unsetenv GNUSTEP_USER_ROOT
+Only in gnustep-make-2.6.6.patched: GNUstep.csh.in~
+diff -r -u gnustep-make-2.6.6/GNUstep.sh.in gnustep-make-2.6.6.patched/GNUstep.sh.in
+--- gnustep-make-2.6.6/GNUstep.sh.in	2012-02-21 20:21:38.000000000 +0600
++++ gnustep-make-2.6.6.patched/GNUstep.sh.in	2015-01-18 14:48:09.000000000 +0600
+@@ -173,7 +173,6 @@
+ fi
+ export GNUSTEP_MAKEFILES
+ 
+-
+ if [ "$GNUSTEP_MAKE_STRICT_V2_MODE" = "yes" ]; then
+   # Make sure this is never set in gnustep-make v2 strict mode; it
+   # might have been set in the config file.
+@@ -300,7 +299,7 @@
+ # for each duplicate.  When there are many duplicates it's faster to
+ # use print_unique_pathlist.sh first to remove them and skip the
+ # echos+greps later.
+-GNUSTEP_TOOLS_PATHLIST=`$GNUSTEP_MAKEFILES/print_unique_pathlist.sh "$GNUSTEP_USER_TOOLS" "$GNUSTEP_LOCAL_TOOLS" "$GNUSTEP_NETWORK_TOOLS" "$GNUSTEP_SYSTEM_TOOLS" $fixup_paths`
++GNUSTEP_TOOLS_PATHLIST=$NIX_GNUSTEP_SYSTEM_TOOLS
+ 
+ # Now, we check the paths in GNUSTEP_*_ADMIN_TOOLS.  These paths
+ # should only be used by Administrators -- normal users don't have
+@@ -313,7 +312,7 @@
+ 
+ # So we examine GNUSTEP_*_ADMIN_TOOLS; if we find any path in that
+ # list that exists and that we can write to, we add it to our PATH.
+-for dir in "$GNUSTEP_SYSTEM_ADMIN_TOOLS" "$GNUSTEP_NETWORK_ADMIN_TOOLS" "$GNUSTEP_LOCAL_ADMIN_TOOLS" "$GNUSTEP_USER_ADMIN_TOOLS"; do
++for dir in $(echo "$NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS" | tr ":" "\n"); do
+   if [ -d "$dir"  -a  -w "$dir" ]; then
+     # Only add the new dir if it's not already in GNUSTEP_TOOLS_PATHLIST
+     if (echo ":${GNUSTEP_TOOLS_PATHLIST}:" \
+@@ -356,7 +355,7 @@
+ export PATH
+ 
+ # Determine the library paths
+-GNUSTEP_LIBRARIES_PATHLIST=`$GNUSTEP_MAKEFILES/print_unique_pathlist.sh "$GNUSTEP_USER_LIBRARIES" "$GNUSTEP_LOCAL_LIBRARIES" "$GNUSTEP_NETWORK_LIBRARIES" "$GNUSTEP_SYSTEM_LIBRARIES" $fixup_paths`
++GNUSTEP_LIBRARIES_PATHLIST=$NIX_GNUSTEP_SYSTEM_LIBRARIES
+ 
+ old_IFS="$IFS"
+ IFS=:
+@@ -486,7 +485,7 @@
+ #
+ # Setup Java CLASSPATH and Guile GUILE_LOAD_PATH
+ #
+-GNUSTEP_LIBRARY_PATHLIST=`$GNUSTEP_MAKEFILES/print_unique_pathlist.sh "$GNUSTEP_USER_LIBRARY" "$GNUSTEP_LOCAL_LIBRARY" "$GNUSTEP_NETWORK_LIBRARY" "$GNUSTEP_SYSTEM_LIBRARY" $fixup_paths`
++GNUSTEP_LIBRARY_PATHLIST=$NIX_GNUSTEP_SYSTEM_LIBRARY
+ 
+ old_IFS="$IFS"
+ IFS=:
+@@ -526,7 +525,7 @@
+ # xxx/Library/Documentation/info, are found by the info browsing
+ # programs.  To get this effect, we add those paths to INFOPATH.
+ #
+-GNUSTEP_INFO_PATHLIST=`$GNUSTEP_MAKEFILES/print_unique_pathlist.sh "$GNUSTEP_USER_DOC_INFO" "$GNUSTEP_LOCAL_DOC_INFO" "$GNUSTEP_NETWORK_DOC_INFO" "$GNUSTEP_SYSTEM_DOC_INFO" $fixup_paths`
++GNUSTEP_INFO_PATHLIST=$NIX_GNUSTEP_SYSTEM_DOC_INFO
+ old_IFS="$IFS"
+ IFS=:
+ for dir in $GNUSTEP_INFO_PATHLIST; do
+@@ -559,6 +558,7 @@
+ 
+   unset GNUSTEP_KEEP_CONFIG_FILE GNUSTEP_KEEP_USER_CONFIG_FILE
+ 
++  
+   export GNUSTEP_CONFIG_FILE GNUSTEP_USER_CONFIG_FILE
+ 
+   export GNUSTEP_USER_DEFAULTS_DIR
+diff -r -u gnustep-make-2.6.6/GNUstep-strict-v2.conf.in gnustep-make-2.6.6.patched/GNUstep-strict-v2.conf.in
+--- gnustep-make-2.6.6/GNUstep-strict-v2.conf.in	2008-01-15 20:35:36.000000000 +0600
++++ gnustep-make-2.6.6.patched/GNUstep-strict-v2.conf.in	2014-12-07 22:04:56.000000000 +0600
+@@ -47,7 +47,6 @@
+ # Traditionally, this is /usr/GNUstep/System/Library/Makefiles
+ GNUSTEP_MAKEFILES=@GNUSTEP_MAKEFILES@
+ 
+-
+ # This is where the user home directories are.  Only used to provide
+ # NSUserDirectory in gnustep-base.  Never used anywhere else.
+ GNUSTEP_SYSTEM_USERS_DIR=@GNUSTEP_SYSTEM_USERS_DIR@
+diff -r -u gnustep-make-2.6.6/library-combo.make gnustep-make-2.6.6.patched/library-combo.make
+--- gnustep-make-2.6.6/library-combo.make	2012-02-21 19:53:02.000000000 +0600
++++ gnustep-make-2.6.6.patched/library-combo.make	2014-12-09 20:15:05.000000000 +0600
+@@ -142,7 +142,7 @@
+ #
+ # Third-party foundations not using make package
+ # Our own foundation will install a base.make file into 
+-# $GNUSTEP_MAKEFILES/Additional/ to set the needed flags
++# $NIX_GNUSTEP_MAKEFILES_ADDITIONAL to set the needed flags
+ #
+ ifeq ($(FOUNDATION_LIB), nx)
+   # -framework Foundation is used both to find headers, and to link
+@@ -166,7 +166,7 @@
+ 
+ #
+ # FIXME - Ask Helge to move this inside his libFoundation, and have 
+-# it installed as a $(GNUSTEP_MAKEFILES)/Additional/libFoundation.make
++# it installed as a $(NIX_GNUSTEP_MAKEFILES_ADDITIONAL)/libFoundation.make
+ #
+ ifeq ($(FOUNDATION_LIB),fd)
+   -include $(GNUSTEP_MAKEFILES)/libFoundation.make
+@@ -193,7 +193,7 @@
+ GUI_LIBS = 
+ #
+ # Third-party GUI libraries - our own sets its flags into 
+-# $(GNUSTEP_MAKEFILES)/Additional/gui.make
++# $(NIX_GNUSTEP_MAKEFILES_ADDITIONAL)/gui.make
+ #
+ ifeq ($(GUI_LIB), nx)
+   GUI_DEFINE = -DNeXT_GUI_LIBRARY=1
+diff -r -u gnustep-make-2.6.6/rules.make gnustep-make-2.6.6.patched/rules.make
+--- gnustep-make-2.6.6/rules.make	2013-07-04 16:05:44.000000000 +0600
++++ gnustep-make-2.6.6.patched/rules.make	2014-12-09 21:31:04.000000000 +0600
+@@ -667,7 +667,9 @@
+ 	exit 1$(END_ECHO)
+ endif
+ 
+-$(GNUSTEP_MAKEFILES)/Additional/*.make: ;
++ifneq ($(NIX_GNUSTEP_MAKEFILES_ADDITIONAL),)
++$(NIX_GNUSTEP_MAKEFILES_ADDITIONAL): ;
++endif
+ 
+ $(GNUSTEP_MAKEFILES)/Master/*.make: ;
+ 
diff --git a/pkgs/by-name/gn/gnustep-make/package.nix b/pkgs/by-name/gn/gnustep-make/package.nix
new file mode 100644
index 000000000000..66fe1c42b1b3
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-make/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  clangStdenv,
+  fetchurl,
+  gnustep-libobjc,
+  which,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "gnustep-make";
+  version = "2.9.2";
+
+  src = fetchurl {
+    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-make-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-9UDfnw4drrPSOwjhSyBLKkbx0KQAXLFxyVMjQTgG5OE=";
+  };
+
+  configureFlags = [
+    "--with-layout=fhs-system"
+    "--disable-install-p"
+  ];
+
+  preConfigure = ''
+    configureFlags="$configureFlags --with-config-file=$out/etc/GNUstep/GNUstep.conf"
+  '';
+
+  makeFlags = [
+    "GNUSTEP_INSTALLATION_DOMAIN=SYSTEM"
+  ];
+
+  buildInputs = [ gnustep-libobjc ];
+
+  propagatedBuildInputs = [ which ];
+
+  patches = [ ./fixup-paths.patch ];
+  setupHook = ./setup-hook.sh;
+
+  meta = {
+    changelog = "https://github.com/gnustep/tools-make/releases/tag/make-${
+      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }";
+    description = "Build manager for GNUstep";
+    homepage = "https://gnustep.github.io/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [
+      ashalkhakov
+      dblsaiko
+      matthewbauer
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/gn/gnustep-make/setup-hook.sh b/pkgs/by-name/gn/gnustep-make/setup-hook.sh
new file mode 100644
index 000000000000..202084cc671d
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-make/setup-hook.sh
@@ -0,0 +1,71 @@
+# this path is used by some packages to install additional makefiles
+export DESTDIR_GNUSTEP_MAKEFILES=$out/share/GNUstep/Makefiles
+
+addGnustepInstallFlags() {
+    installFlagsArray=( \
+      "GNUSTEP_INSTALLATION_DOMAIN=SYSTEM" \
+      "GNUSTEP_SYSTEM_APPS=${!outputLib}/lib/GNUstep/Applications" \
+      "GNUSTEP_SYSTEM_ADMIN_APPS=${!outputLib}/lib/GNUstep/Applications" \
+      "GNUSTEP_SYSTEM_WEB_APPS=${!outputLib}/lib/GNUstep/WebApplications" \
+      "GNUSTEP_SYSTEM_TOOLS=${!outputBin}/bin" \
+      "GNUSTEP_SYSTEM_ADMIN_TOOLS=${!outputBin}/sbin" \
+      "GNUSTEP_SYSTEM_LIBRARY=${!outputLib}/lib/GNUstep" \
+      "GNUSTEP_SYSTEM_HEADERS=${!outputInclude}/include" \
+      "GNUSTEP_SYSTEM_LIBRARIES=${!outputLib}/lib" \
+      "GNUSTEP_SYSTEM_DOC=${!outputDoc}/share/GNUstep/Documentation" \
+      "GNUSTEP_SYSTEM_DOC_MAN=${!outputMan}/share/man" \
+      "GNUSTEP_SYSTEM_DOC_INFO=${!outputInfo}/share/info" \
+    )
+}
+
+appendToVar preInstallPhases addGnustepInstallFlags
+
+addGNUstepEnvVars() {
+    local filename
+
+    gsAddToSearchPath() {
+        if [[ -d "$2" && "${!1-}" != *"$2"* ]]; then
+            addToSearchPath "$1" "$2"
+        fi
+    }
+
+    gsAddToIncludeSearchPath() {
+        local -n ref="$1"
+
+        # NOTE: contrary to the one in wrapGNUstepAppsHook, use -e here instead of -d since it's also used for the makefiles
+        if [[ -e "$2" && "${ref-}" != *"$2"* ]]; then
+            if [[ "${ref-}" != "" ]]; then
+                ref+=" "
+            fi
+
+            ref+="$2"
+        fi
+    }
+
+    for filename in $1/share/GNUstep/Makefiles/Additional/*.make ; do
+        gsAddToIncludeSearchPath NIX_GNUSTEP_MAKEFILES_ADDITIONAL "$filename"
+    done
+
+    export NIX_GNUSTEP_MAKEFILES_ADDITIONAL
+
+    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$1/lib/GNUstep/Applications"
+    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$1/lib/GNUstep/Applications"
+    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$1/lib/GNUstep/WebApplications"
+    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$1/bin"
+    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$1/sbin"
+    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$1/lib/GNUstep"
+    gsAddToIncludeSearchPath NIX_GNUSTEP_SYSTEM_HEADERS "$1/include"
+    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$1/lib"
+    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$1/share/GNUstep/Documentation"
+    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$1/share/man"
+    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$1/share/info"
+}
+addEnvHooks "$targetOffset" addGNUstepEnvVars
+
+gsmakeSetup() {
+    export GNUSTEP_MAKEFILES="$(gnustep-config --variable=GNUSTEP_MAKEFILES)"
+
+    . $GNUSTEP_MAKEFILES/GNUstep.sh
+}
+
+preConfigureHooks+=(gsmakeSetup)
diff --git a/pkgs/by-name/gn/gnustep-systempreferences/package.nix b/pkgs/by-name/gn/gnustep-systempreferences/package.nix
new file mode 100644
index 000000000000..978aae80d3f2
--- /dev/null
+++ b/pkgs/by-name/gn/gnustep-systempreferences/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  clangStdenv,
+  fetchurl,
+  gnustep-back,
+  gnustep-base,
+  gnustep-gui,
+  gnustep-make,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "system-preferences";
+  version = "1.2.0";
+
+  src = fetchurl {
+    url = "ftp://ftp.gnustep.org/pub/gnustep/usr-apps/SystemPreferences-${finalAttrs.version}.tar.gz";
+    sha256 = "1fg7c3ihfgvl6n21rd17fs9ivx3l8ps874m80vz86n1callgs339";
+  };
+
+  nativeBuildInputs = [
+    gnustep-make
+    wrapGNUstepAppsHook
+  ];
+
+  buildInputs = [
+    gnustep-back
+    gnustep-base
+    gnustep-gui
+  ];
+
+  meta = {
+    description = "Settings manager for the GNUstep environment and its applications";
+    homepage = "https://gnustep.github.io/";
+    license = lib.licenses.lgpl2Plus;
+    mainProgram = "SystemPreferences";
+    maintainers = with lib.maintainers; [
+      ashalkhakov
+      dblsaiko
+      matthewbauer
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/go/gorm/package.nix b/pkgs/by-name/go/gorm/package.nix
new file mode 100644
index 000000000000..079b75a8a12c
--- /dev/null
+++ b/pkgs/by-name/go/gorm/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  clangStdenv,
+  fetchzip,
+  gnustep-back,
+  gnustep-base,
+  gnustep-gui,
+  gnustep-make,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "gorm";
+  version = "1.4.0";
+
+  src = fetchzip {
+    url = "ftp://ftp.gnustep.org/pub/gnustep/dev-apps/gorm-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-B7NNRA3qA2PFbb03m58EBBONuIciLf6eU+YSR0qvaCo=";
+  };
+
+  nativeBuildInputs = [
+    gnustep-make
+    wrapGNUstepAppsHook
+  ];
+
+  buildInputs = [
+    gnustep-back
+    gnustep-base
+    gnustep-gui
+  ];
+
+  meta = {
+    description = "Graphical Object Relationship Modeller is an easy-to-use interface designer for GNUstep";
+    homepage = "https://gnustep.github.io/";
+    license = lib.licenses.lgpl2Plus;
+    mainProgram = "Gorm";
+    maintainers = with lib.maintainers; [
+      ashalkhakov
+      dblsaiko
+      matthewbauer
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/gw/gworkspace/package.nix b/pkgs/by-name/gw/gworkspace/package.nix
new file mode 100644
index 000000000000..28eaca21359f
--- /dev/null
+++ b/pkgs/by-name/gw/gworkspace/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  clangStdenv,
+  fetchurl,
+  gnustep-back,
+  gnustep-base,
+  gnustep-gui,
+  gnustep-make,
+  gnustep-systempreferences,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "gworkspace";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "ftp://ftp.gnustep.org/pub/gnustep/usr-apps/gworkspace-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-M7dV7RVatw8gdYHQlRi5wNBd6MGT9GqW04R/DoKNu6I=";
+  };
+
+  # additional dependencies:
+  # - PDFKit framework from http://gap.nongnu.org/
+  # - TODO: to --enable-gwmetadata, need libDBKit as well as sqlite!
+  nativeBuildInputs = [
+    gnustep-make
+    wrapGNUstepAppsHook
+  ];
+
+  buildInputs = [
+    gnustep-back
+    gnustep-base
+    gnustep-gui
+    gnustep-systempreferences
+  ];
+
+  configureFlags = [ "--with-inotify" ];
+
+  meta = {
+    description = "Workspace manager for GNUstep";
+    homepage = "https://gnustep.github.io/";
+    license = lib.licenses.lgpl2Plus;
+    mainProgram = "GWorkspace";
+    maintainers = with lib.maintainers; [
+      ashalkhakov
+      dblsaiko
+      matthewbauer
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ow/owl-compositor/package.nix b/pkgs/by-name/ow/owl-compositor/package.nix
index 15ba9de7d753..8c7dc6192969 100644
--- a/pkgs/by-name/ow/owl-compositor/package.nix
+++ b/pkgs/by-name/ow/owl-compositor/package.nix
@@ -1,7 +1,10 @@
 { lib
 , clangStdenv
 , fetchFromGitHub
-, gnustep
+, gnustep-make
+, gnustep-base
+, gnustep-gui
+, wrapGNUstepAppsHook
 , libxkbcommon
 , makeWrapper
 , wayland
@@ -41,8 +44,8 @@ stdenv.mkDerivation {
     darwin.DarwinTools
     darwin.bootstrap_cmds
   ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    gnustep.make
-    gnustep.wrapGNUstepAppsHook
+    gnustep-make
+    wrapGNUstepAppsHook
   ];
 
   buildInputs = [
@@ -51,9 +54,8 @@ stdenv.mkDerivation {
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.Cocoa
   ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    gnustep.back
-    gnustep.base
-    gnustep.gui
+    gnustep-base
+    gnustep-gui
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/pi/pikopixel/package.nix b/pkgs/by-name/pi/pikopixel/package.nix
index c65353143368..5111cb24970d 100644
--- a/pkgs/by-name/pi/pikopixel/package.nix
+++ b/pkgs/by-name/pi/pikopixel/package.nix
@@ -1,7 +1,10 @@
 { lib
 , clangStdenv
 , fetchurl
-, gnustep
+, gnustep-make
+, gnustep-base
+, gnustep-gui
+, wrapGNUstepAppsHook
 }:
 
 clangStdenv.mkDerivation rec {
@@ -16,14 +19,13 @@ clangStdenv.mkDerivation rec {
   sourceRoot = "PikoPixel.Sources.${version}/PikoPixel";
 
   nativeBuildInputs = [
-    gnustep.make
-    gnustep.wrapGNUstepAppsHook
+    gnustep-make
+    wrapGNUstepAppsHook
   ];
 
   buildInputs = [
-    gnustep.base
-    gnustep.gui
-    gnustep.back
+    gnustep-base
+    gnustep-gui
   ];
 
   # Fix the Exec and Icon paths in the .desktop file, and save the file in the
diff --git a/pkgs/by-name/pr/projectcenter/package.nix b/pkgs/by-name/pr/projectcenter/package.nix
new file mode 100644
index 000000000000..ececb3bcf066
--- /dev/null
+++ b/pkgs/by-name/pr/projectcenter/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  gdb,
+  gnumake,
+  gnustep-back,
+  gnustep-base,
+  gnustep-gui,
+  gnustep-make,
+  gorm,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "projectcenter";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "gnustep";
+    repo = "apps-projectcenter";
+    rev = "projectcenter-${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-uXT2UUvMZNc6Fqi2BUXQimbZk8b3IqXzB+A2btBOmms=";
+  };
+
+  nativeBuildInputs = [
+    gnustep-make
+    wrapGNUstepAppsHook
+  ];
+
+  # NOTE: need a patch for ProjectCenter to help it locate some necessary tools:
+  # 1. Framework/PCProjectLauncher.m, locate gdb (say among NIX_GNUSTEP_SYSTEM_TOOLS)
+  # 2. Framework/PCProjectBuilder.m, locate gmake (similar)
+  propagatedBuildInputs = [
+    gdb
+    gnumake
+    gnustep-back
+    gnustep-base
+    gnustep-gui
+    gorm
+  ];
+
+  meta = {
+    description = "GNUstep's integrated development environment";
+    homepage = "https://gnustep.github.io/";
+    license = lib.licenses.lgpl2Plus;
+    mainProgram = "ProjectCenter";
+    maintainers = with lib.maintainers; [
+      ashalkhakov
+      dblsaiko
+      matthewbauer
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/so/sogo/package.nix b/pkgs/by-name/so/sogo/package.nix
index 4cd51f1307a0..2ce92f5d5b08 100644
--- a/pkgs/by-name/so/sogo/package.nix
+++ b/pkgs/by-name/so/sogo/package.nix
@@ -1,9 +1,12 @@
-{ gnustep, lib, fetchFromGitHub, makeWrapper, python3, lndir, libxcrypt
+{ lib, clangStdenv, fetchFromGitHub, fetchpatch, makeWrapper, python3, lndir, libxcrypt
 , openssl, openldap, sope, libmemcached, curl, libsodium, libytnef, libzip, pkg-config, nixosTests
 , oath-toolkit
+, gnustep-make
+, gnustep-base
 , enableActiveSync ? false
 , libwbxml }:
-gnustep.stdenv.mkDerivation rec {
+
+clangStdenv.mkDerivation rec {
   pname = "sogo";
   version = "5.11.2";
 
@@ -15,8 +18,8 @@ gnustep.stdenv.mkDerivation rec {
     hash = "sha256-c+547x7ugYoLMgGVLcMmmb9rzquRJOv8n+Js2CuE7I0=";
   };
 
-  nativeBuildInputs = [ gnustep.make makeWrapper python3 pkg-config ];
-  buildInputs = [ gnustep.base sope openssl libmemcached curl libsodium libytnef libzip openldap oath-toolkit libxcrypt ]
+  nativeBuildInputs = [ gnustep-make makeWrapper python3 pkg-config ];
+  buildInputs = [ gnustep-base sope openssl libmemcached curl libsodium libytnef libzip openldap oath-toolkit libxcrypt ]
     ++ lib.optional enableActiveSync libwbxml;
 
   patches = lib.optional enableActiveSync ./enable-activesync.patch;
@@ -33,7 +36,7 @@ gnustep.stdenv.mkDerivation rec {
 
     # Move all GNUStep makefiles to a common directory
     mkdir -p makefiles
-    cp -r {${gnustep.make},${sope}}/share/GNUstep/Makefiles/* makefiles
+    cp -r {${gnustep-make},${sope}}/share/GNUstep/Makefiles/* makefiles
 
     # Modify the search path for GNUStep makefiles
     find . -type f -name GNUmakefile -exec sed -i "s:\\$.GNUSTEP_MAKEFILES.:$PWD/makefiles:g" {} +
@@ -50,11 +53,11 @@ gnustep.stdenv.mkDerivation rec {
   preFixup = ''
     # Create gnustep.conf
     mkdir -p $out/share/GNUstep
-    cp ${gnustep.make}/etc/GNUstep/GNUstep.conf $out/share/GNUstep/
-    sed -i "s:${gnustep.make}:$out:g" $out/share/GNUstep/GNUstep.conf
+    cp ${gnustep-make}/etc/GNUstep/GNUstep.conf $out/share/GNUstep/
+    sed -i "s:${gnustep-make}:$out:g" $out/share/GNUstep/GNUstep.conf
 
     # Link in GNUstep base
-    ${lndir}/bin/lndir ${lib.getLib gnustep.base}/lib/GNUstep/ $out/lib/GNUstep/
+    ${lndir}/bin/lndir ${lib.getLib gnustep-base}/lib/GNUstep/ $out/lib/GNUstep/
 
     # Link in sope
     ${lndir}/bin/lndir ${sope}/ $out/
@@ -80,4 +83,3 @@ gnustep.stdenv.mkDerivation rec {
     maintainers = with maintainers; [ jceb ];
   };
 }
-
diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index 67fcb756e9bc..b82c647c1740 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -1,7 +1,10 @@
-{ gnustep, lib, fetchFromGitHub, fetchpatch, libxml2, openssl
-, openldap, mariadb, libmysqlclient, postgresql }:
+{ lib, clangStdenv, fetchFromGitHub, fetchpatch, libxml2, openssl
+, openldap, mariadb, libmysqlclient, postgresql
+, gnustep-make
+, gnustep-base
+}:
 
-gnustep.stdenv.mkDerivation rec {
+clangStdenv.mkDerivation rec {
   pname = "sope";
   version = "5.11.2";
 
@@ -12,8 +15,8 @@ gnustep.stdenv.mkDerivation rec {
     hash = "sha256-6vec2ZgpK5jcKr3c2SLn6fLAun56MDjupWtR6dMdjag=";
   };
 
-  nativeBuildInputs = [ gnustep.make ];
-  buildInputs = [ gnustep.base libxml2 openssl ]
+  nativeBuildInputs = [ gnustep-make ];
+  buildInputs = [ gnustep-base libxml2 openssl ]
     ++ lib.optional (openldap != null) openldap
     ++ lib.optionals (mariadb != null) [ libmysqlclient mariadb ]
     ++ lib.optional (postgresql != null) postgresql;
@@ -24,7 +27,7 @@ gnustep.stdenv.mkDerivation rec {
   # installed to in the install phase. We move them over after the installation.
   preConfigure = ''
     mkdir -p /build/Makefiles
-    ln -s ${gnustep.make}/share/GNUstep/Makefiles/* /build/Makefiles
+    ln -s ${gnustep-make}/share/GNUstep/Makefiles/* /build/Makefiles
     cat <<EOF > /build/GNUstep.conf
     GNUSTEP_MAKEFILES=/build/Makefiles
     EOF
diff --git a/pkgs/by-name/wr/wrapGNUstepAppsHook/package.nix b/pkgs/by-name/wr/wrapGNUstepAppsHook/package.nix
new file mode 100644
index 000000000000..1485f8a8ae1b
--- /dev/null
+++ b/pkgs/by-name/wr/wrapGNUstepAppsHook/package.nix
@@ -0,0 +1,9 @@
+{
+  makeBinaryWrapper,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "wrapGNUstepAppsHook";
+  propagatedBuildInputs = [ makeBinaryWrapper ];
+} ./wrapGNUstepAppsHook.sh
diff --git a/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh b/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
new file mode 100644
index 000000000000..8218ff1e7746
--- /dev/null
+++ b/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
@@ -0,0 +1,96 @@
+if [[ -z "${__nix_wrapGNUstepAppsHook-}" ]]; then
+    __nix_wrapGNUstepAppsHook=1 # Don't run this hook more than once.
+
+    # Inherit arguments given in mkDerivation
+    gnustepWrapperArgs=(${gnustepWrapperArgs-})
+
+    gnustepConfigVars+=(
+        GNUSTEP_MAKEFILES
+        NIX_GNUSTEP_SYSTEM_APPS
+        NIX_GNUSTEP_SYSTEM_ADMIN_APPS
+        NIX_GNUSTEP_SYSTEM_WEB_APPS
+        NIX_GNUSTEP_SYSTEM_TOOLS
+        NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS
+        NIX_GNUSTEP_SYSTEM_LIBRARY
+        NIX_GNUSTEP_SYSTEM_HEADERS
+        NIX_GNUSTEP_SYSTEM_LIBRARIES
+        NIX_GNUSTEP_SYSTEM_DOC
+        NIX_GNUSTEP_SYSTEM_DOC_MAN
+        NIX_GNUSTEP_SYSTEM_DOC_INFO
+    )
+
+    wrapGNUstepApp() {
+        wrapProgram "$1" \
+            --set GNUSTEP_CONFIG_FILE "$out/GNUstep.conf" \
+            "${gnustepWrapperArgs[@]}"
+    }
+
+    ensureGNUstepConfig() (
+        if [[ -f "$out/GNUstep.conf" ]]; then
+            return
+        fi
+
+        echo "writing GNUstep config file"
+
+        gsAddToSearchPath() {
+            if [[ -d "$2" && "${!1-}" != *"$2"* ]]; then
+                addToSearchPath "$1" "$2"
+            fi
+        }
+
+        gsAddToIncludeSearchPath() {
+            local -n ref="$1"
+
+            if [[ -d "$2" && "${ref-}" != *"$2"* ]]; then
+                if [[ "${ref-}" != "" ]]; then
+                    ref+=" "
+                fi
+
+                ref+="$2"
+            fi
+        }
+
+        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$out/lib/GNUstep/Applications"
+        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$out/lib/GNUstep/Applications"
+        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$out/lib/GNUstep/WebApplications"
+        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$out/bin"
+        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$out/sbin"
+        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$out/lib/GNUstep"
+        gsAddToIncludeSearchPath NIX_GNUSTEP_SYSTEM_HEADERS "$out/include"
+        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$out/lib"
+        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$out/share/GNUstep/Documentation"
+        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$out/share/man"
+        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$out/share/info"
+
+        for var in "${gnustepConfigVars[@]}"; do
+            if [[ -n "${!var-}" ]]; then
+                printf '%s="%s"\n' "$var" "${!var}"
+            fi
+        done > "$out/GNUstep.conf"
+    )
+
+    # Note: $gnustepWrapperArgs still gets defined even if ${dontWrapGNUstepApps-} is set.
+    wrapGNUstepAppsHook() {
+        # skip this hook when requested
+        [[ -z "${dontWrapGNUstepApps-}" ]] || return 0
+
+        # guard against running multiple times (e.g. due to propagation)
+        [[ -z "$wrapGNUstepAppsHookHasRun" ]] || return 0
+        wrapGNUstepAppsHookHasRun=1
+
+        local targetDirs=("$prefix/bin")
+        echo "wrapping GNUstep applications in ${targetDirs[@]}"
+
+        for targetDir in "${targetDirs[@]}"; do
+            [[ -d "$targetDir" ]] || continue
+
+            while IFS= read -r -d '' file; do
+                ensureGNUstepConfig
+                echo "wrapping $file"
+                wrapGNUstepApp "$file"
+            done < <(find "$targetDir" ! -type d -executable -print0)
+        done
+    }
+
+    fixupOutputHooks+=(wrapGNUstepAppsHook)
+fi
diff --git a/pkgs/desktops/gnustep/back/default.nix b/pkgs/desktops/gnustep/back/default.nix
deleted file mode 100644
index e4ec5d03010a..000000000000
--- a/pkgs/desktops/gnustep/back/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, stdenv
-, make
-, wrapGNUstepAppsHook
-, cairo
-, fetchzip
-, base
-, gui
-, fontconfig
-, freetype
-, pkg-config
-, libXft
-, libXmu
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnustep-back";
-  version = "0.31.0";
-
-  src = fetchzip {
-    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-back-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-CjcoXlKiPVPJMOdrBKjxiNauTZvLcId5Lb8DzbgBbBg=";
-  };
-
-  nativeBuildInputs = [ make pkg-config wrapGNUstepAppsHook ];
-  buildInputs = [ cairo base gui fontconfig freetype libXft libXmu ];
-
-  meta = {
-    description = "Generic backend for GNUstep";
-    mainProgram = "gpbs";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ ashalkhakov matthewbauer dblsaiko ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnustep/base/default.nix b/pkgs/desktops/gnustep/base/default.nix
deleted file mode 100644
index bab6487cc988..000000000000
--- a/pkgs/desktops/gnustep/base/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  aspell,
-  audiofile,
-  make,
-  wrapGNUstepAppsHook,
-  cups,
-  fetchzip,
-  fetchpatch,
-  gmp,
-  gnutls,
-  libffi,
-  binutils-unwrapped,
-  libjpeg,
-  libtiff,
-  libpng,
-  giflib,
-  libxml2,
-  libxslt,
-  libiconv,
-  libobjc,
-  libgcrypt,
-  icu,
-  pkg-config,
-  portaudio,
-  libiberty,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnustep-base";
-  version = "1.29.0";
-  src = fetchzip {
-    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-base-${finalAttrs.version}.tar.gz";
-    hash = "sha256-4fjdsLBsYEDxLOFrq17dKii2sLKvOaFCu0cw3qQtM5U=";
-  };
-  outputs = [
-    "out"
-    "dev"
-    "lib"
-  ];
-  nativeBuildInputs = [
-    pkg-config
-    make
-    wrapGNUstepAppsHook
-  ];
-  propagatedBuildInputs = [
-    aspell
-    audiofile
-    cups
-    gmp
-    gnutls
-    libffi
-    binutils-unwrapped
-    libjpeg
-    libtiff
-    libpng
-    giflib
-    libxml2
-    libxslt
-    libiconv
-    libobjc
-    libgcrypt
-    icu
-    portaudio
-    libiberty
-  ];
-  patches = [
-    ./fixup-paths.patch
-    # https://github.com/gnustep/libs-base/issues/212 / https://www.sogo.nu/bugs/view.php?id=5416#c15585
-    (fetchpatch {
-      url = "https://github.com/gnustep/libs-base/commit/bd5f2909e6edc8012a0a6e44ea1402dfbe1353a4.patch";
-      revert = true;
-      sha256 = "02awigkbhqa60hfhqfh2wjsa960y3q6557qck1k2l231piz2xasa";
-    })
-    # https://github.com/gnustep/libs-base/issues/294
-    (fetchpatch {
-      url = "https://github.com/gnustep/libs-base/commit/37913d006d96a6bdcb963f4ca4889888dcce6094.patch";
-      sha256 = "PyOmzRIirSKG5SQY+UwD6moCidPb8PXCx3aFgfwxsXE=";
-    })
-    # https://github.com/gnustep/libs-base/pull/334
-    (fetchpatch {
-      url = "https://github.com/gnustep/libs-base/commit/b4feee311f2beaf499a5742967213f523de30f16.patch";
-      excludes = [ "ChangeLog" ];
-      hash = "sha256-r0qpxjpEM6y+F/gju6JhpDNxnFJNHFG/mt3NmC1hWrs=";
-    })
-  ];
-
-  meta = {
-    changelog = "https://github.com/gnustep/libs-base/releases/tag/base-${
-      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }";
-    description = "Implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      matthewbauer
-      dblsaiko
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnustep/base/fixup-paths.patch b/pkgs/desktops/gnustep/base/fixup-paths.patch
deleted file mode 100644
index fa28412dbf62..000000000000
--- a/pkgs/desktops/gnustep/base/fixup-paths.patch
+++ /dev/null
@@ -1,373 +0,0 @@
-diff -r -u gnustep-base-1.24.7/Makefile.postamble gnustep-base-1.24.7.patched/Makefile.postamble
---- gnustep-base-1.24.7/Makefile.postamble	2011-07-15 19:53:45.000000000 +0600
-+++ gnustep-base-1.24.7.patched/Makefile.postamble	2014-11-29 22:25:07.000000000 +0600
-@@ -38,13 +38,13 @@
- # Things to do after compiling
- # after-all::
- 
--$(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional:
--	$(ECHO_CREATING)$(MKDIRS) $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional$(END_ECHO)
-+$(DESTDIR_GNUSTEP_MAKEFILES)/Additional:
-+	$(ECHO_CREATING)$(MKDIRS) $(DESTDIR_GNUSTEP_MAKEFILES)/Additional$(END_ECHO)
- 
- # Things to do before installing
--before-install:: $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional
-+before-install:: $(DESTDIR_GNUSTEP_MAKEFILES)/Additional
- 	$(ECHO_NOTHING)$(INSTALL_DATA) base.make \
--	    $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional/base.make$(END_ECHO)
-+	    $(DESTDIR_GNUSTEP_MAKEFILES)/Additional/base.make$(END_ECHO)
- 
- # Things to do after installing
- # after-install::
-@@ -54,7 +54,7 @@
- 
- # Things to do after uninstalling
- after-uninstall::
--	$(ECHO_NOTHING)rm -f $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional/base.make$(END_ECHO)
-+	$(ECHO_NOTHING)rm -f $(DESTDIR_GNUSTEP_MAKEFILES)/Additional/base.make$(END_ECHO)
- 
- # Things to do before cleaning
- # before-clean::
-diff -r -u gnustep-base-1.24.7/Source/NSPathUtilities.m gnustep-base-1.24.7.patched/Source/NSPathUtilities.m
---- gnustep-base-1.24.7/Source/NSPathUtilities.m	2014-01-14 13:21:10.000000000 +0600
-+++ gnustep-base-1.24.7.patched/Source/NSPathUtilities.m	2015-01-25 13:59:37.000000000 +0600
-@@ -153,16 +153,27 @@
- static NSString *gnustepLocalUsersDir = nil;
- 
- static NSString *gnustepSystemApps = nil;
-+static NSArray *gnustepSystemAppsNix = nil;
- static NSString *gnustepSystemAdminApps = nil;
-+static NSArray *gnustepSystemAdminAppsNix = nil;
- static NSString *gnustepSystemWebApps = nil;
-+static NSArray *gnustepSystemWebAppsNix = nil;
- static NSString *gnustepSystemTools = nil;
-+static NSArray *gnustepSystemToolsNix = nil;
- static NSString *gnustepSystemAdminTools = nil;
-+static NSArray *gnustepSystemAdminToolsNix = nil;
- static NSString *gnustepSystemLibrary = nil;
-+static NSArray *gnustepSystemLibraryNix = nil;
- static NSString *gnustepSystemLibraries = nil;
-+static NSArray *gnustepSystemLibrariesNix = nil;
- static NSString *gnustepSystemHeaders = nil;
-+static NSArray *gnustepSystemHeadersNix = nil;
- static NSString *gnustepSystemDocumentation = nil;
-+static NSArray *gnustepSystemDocumentationNix = nil;
- static NSString *gnustepSystemDocumentationInfo = nil;
-+static NSArray *gnustepSystemDocumentationInfoNix = nil;
- static NSString *gnustepSystemDocumentationMan = nil;
-+static NSArray *gnustepSystemDocumentationManNix = nil;
- 
- static NSString *gnustepNetworkApps = nil;
- static NSString *gnustepNetworkAdminApps = nil;
-@@ -258,6 +269,18 @@
-     }\
- })
- 
-+/* Like ASSIGN_PATH, but permits multiple components in a path
-+ */
-+#define ASSIGN_PATH_NIX(var, dictionary, key) ({\
-+  id val = getPathConfigNix(dictionary, key);\
-+  if (val != nil)\
-+    {\
-+      RELEASE(var);\
-+      var = RETAIN(val);\
-+      [dictionary removeObjectForKey: key];\
-+    }\
-+})
-+
- /* Like ASSIGN_PATH(), but permits the result to be a relative path as that
-  * is what we normally use (the path is within the user's home directory).
-  */
-@@ -368,7 +391,7 @@
- /* Get a full path string */
- static inline NSString *
- getPath(NSString *path)
--{
-+{  
-   if ([path hasPrefix: @"./"] == YES)
-     {
-       path = [gnustepConfigPath stringByAppendingPathComponent:
-@@ -383,6 +406,33 @@
-   return path;
- }
- 
-+static inline NSArray *
-+getPathConfigNix(NSDictionary *dict, NSString *key)
-+{
-+  NSArray *res = nil;
-+  NSMutableArray *paths = nil;
-+  NSString *path;
-+#if defined(__MINGW_)
-+  NSString *sep = @";";
-+#else
-+  NSString *sep = @":";
-+#endif
-+
-+  path = [dict objectForKey: key];
-+  if (path != nil)
-+    {
-+      if ([path rangeOfString:sep].location != NSNotFound)
-+	{
-+	  res = [path componentsSeparatedByString:sep];
-+	}
-+      else
-+	{
-+	  res = [[NSArray alloc] initWithObjects:path, nil];
-+	}
-+    }
-+  return res;
-+}
-+
- /* Get a full path string from a dictionary */
- static inline NSString *
- getPathConfig(NSDictionary *dict, NSString *key)
-@@ -468,6 +518,29 @@
-   ASSIGN_PATH(gnustepSystemDocumentationInfo, c,
-     @"GNUSTEP_SYSTEM_DOC_INFO");
- 
-+  ASSIGN_PATH_NIX(gnustepSystemAppsNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_APPS");
-+  ASSIGN_PATH_NIX(gnustepSystemAdminAppsNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_ADMIN_APPS");
-+  ASSIGN_PATH_NIX(gnustepSystemWebAppsNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_WEB_APPS");
-+  ASSIGN_PATH_NIX(gnustepSystemToolsNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_TOOLS");
-+  ASSIGN_PATH_NIX(gnustepSystemAdminToolsNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS");
-+  ASSIGN_PATH_NIX(gnustepSystemLibraryNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_LIBRARY");
-+  ASSIGN_PATH_NIX(gnustepSystemLibrariesNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_LIBRARIES");
-+  ASSIGN_PATH_NIX(gnustepSystemHeadersNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_HEADERS");
-+  ASSIGN_PATH_NIX(gnustepSystemDocumentationNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_DOC");
-+  ASSIGN_PATH_NIX(gnustepSystemDocumentationManNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_DOC_MAN");
-+  ASSIGN_PATH_NIX(gnustepSystemDocumentationInfoNix, c,
-+    @"NIX_GNUSTEP_SYSTEM_DOC_INFO");
-+
-   ASSIGN_PATH(gnustepNetworkApps, c,
-     @"GNUSTEP_NETWORK_APPS");
-   ASSIGN_PATH(gnustepNetworkAdminApps, c,
-@@ -1235,6 +1308,18 @@
-   DESTROY(gnustepSystemDocumentationMan);
-   DESTROY(gnustepSystemDocumentationInfo);
- 
-+  DESTROY(gnustepSystemAppsNix);
-+  DESTROY(gnustepSystemAdminAppsNix);
-+  DESTROY(gnustepSystemWebAppsNix);
-+  DESTROY(gnustepSystemToolsNix);
-+  DESTROY(gnustepSystemAdminToolsNix);
-+  DESTROY(gnustepSystemLibraryNix);
-+  DESTROY(gnustepSystemLibrariesNix);
-+  DESTROY(gnustepSystemHeadersNix);
-+  DESTROY(gnustepSystemDocumentationNix);
-+  DESTROY(gnustepSystemDocumentationManNix);
-+  DESTROY(gnustepSystemDocumentationInfoNix);
-+
-   DESTROY(gnustepNetworkApps);
-   DESTROY(gnustepNetworkAdminApps);
-   DESTROY(gnustepNetworkWebApps);
-@@ -2183,6 +2268,27 @@
-   if ([add_dir length] > 0 && [paths containsObject: add_dir] == NO) \
-     [paths addObject: add_dir]; \
- }
-+#define ADD_PATH_NIX(mask, base_dirs, add_dir) \
-+if ((domainMask & mask) && (base_dirs != nil)) \
-+{ \
-+  NSEnumerator *e = [base_dirs objectEnumerator]; \
-+  NSString *dir = nil; \
-+  while (dir = [e nextObject]) { \
-+    path = [dir stringByAppendingPathComponent: add_dir]; \
-+    if ([path length] > 0 && [paths containsObject: path] == NO) \
-+      [paths addObject: path]; \
-+  } \
-+}
-+#define ADD_PLATFORM_PATH_NIX(mask, add_dirs) \
-+if ((domainMask & mask) && (add_dirs != nil)) \
-+{ \
-+  NSEnumerator *e = [add_dirs objectEnumerator]; \
-+  NSString *dir = nil; \
-+  while (dir = [e nextObject]) { \
-+    if ([dir length] > 0 && [paths containsObject: dir] == NO) \
-+      [paths addObject:dir]; \
-+  } \
-+}
- 
-   switch (directoryKey)
-     {
-@@ -2191,11 +2297,13 @@
- 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserApps);
- 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalApps);
- 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkApps);
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAppsNix);
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemApps);
- 
- 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserAdminApps);
- 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalAdminApps);
- 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkAdminApps);
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminAppsNix);
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemAdminApps);
- 	}
- 	break;
-@@ -2205,6 +2313,7 @@
- 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserApps);
- 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalApps);
- 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkApps);
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAppsNix);
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemApps);
- 	}
- 	break;
-@@ -2214,6 +2323,7 @@
- 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserApps);
- 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalApps);
- 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkApps);
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAppsNix);
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemApps);
- 
- 	  /* I imagine if ever wanted a separate Demo directory, the
-@@ -2231,6 +2341,7 @@
- 
-       case NSCoreServicesDirectory:
- 	{
-+	  ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix, @"CoreServices");
- 	  ADD_PATH(NSSystemDomainMask, gnustepSystemLibrary, @"CoreServices");
- 	}
- 	break;
-@@ -2248,6 +2359,7 @@
- 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserApps);
- 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalApps);
- 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkApps);
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAppsNix);
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemApps);
- 	}
- 	break;
-@@ -2257,6 +2369,7 @@
- 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserAdminApps);
- 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalAdminApps);
- 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkAdminApps);
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminAppsNix);
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemAdminApps);
- 	}
- 	break;
-@@ -2266,6 +2379,7 @@
- 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserLibrary);
- 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalLibrary);
- 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkLibrary);
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix);
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemLibrary);
- 	}
- 	break;
-@@ -2281,6 +2395,7 @@
- 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserLibrary);
- 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalLibrary);
- 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkLibrary);
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix);
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemLibrary);
- 	}
- 	break;
-@@ -2418,6 +2533,7 @@
- 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserDocumentation);
- 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalDocumentation);
- 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkDocumentation);
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemDocumentationNix);
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemDocumentation);
- 	}
- 	break;
-@@ -2449,6 +2565,7 @@
- 	  ADD_PATH(NSUserDomainMask, gnustepUserLibrary, @"Caches");
- 	  ADD_PATH(NSLocalDomainMask, gnustepLocalLibrary, @"Caches");
- 	  ADD_PATH(NSNetworkDomainMask, gnustepNetworkLibrary, @"Caches");
-+	  ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix, @"Caches");
- 	  ADD_PATH(NSSystemDomainMask, gnustepSystemLibrary, @"Caches");
- 	}
- 	break;
-@@ -2460,6 +2577,8 @@
- 	    @"ApplicationSupport");
- 	  ADD_PATH(NSNetworkDomainMask, gnustepNetworkLibrary,
- 	    @"ApplicationSupport");
-+	  ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix,
-+            @"ApplicationSupport");
- 	  ADD_PATH(NSSystemDomainMask, gnustepSystemLibrary,
- 	    @"ApplicationSupport");
- 	}
-@@ -2471,6 +2590,7 @@
- 	  ADD_PATH(NSUserDomainMask, gnustepUserLibrary, @"Frameworks");
- 	  ADD_PATH(NSLocalDomainMask, gnustepLocalLibrary, @"Frameworks");
- 	  ADD_PATH(NSNetworkDomainMask, gnustepNetworkLibrary, @"Frameworks");
-+	  ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix, @"Frameworks");
- 	  ADD_PATH(NSSystemDomainMask, gnustepSystemLibrary, @"Frameworks");
- 	}
- 	break;
-@@ -2480,6 +2600,7 @@
- 	  ADD_PATH(NSUserDomainMask, gnustepUserLibrary, @"Fonts");
- 	  ADD_PATH(NSLocalDomainMask, gnustepLocalLibrary, @"Fonts");
- 	  ADD_PATH(NSNetworkDomainMask, gnustepNetworkLibrary, @"Fonts");
-+	  ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibraryNix, @"Fonts");
- 	  ADD_PATH(NSSystemDomainMask, gnustepSystemLibrary, @"Fonts");
- 	}
- 	break;
-@@ -2518,6 +2639,12 @@
- 	  if (part)
- 	    ADD_PATH(NSNetworkDomainMask, gnustepNetworkLibraries, part);
- 
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemLibrariesNix);
-+	  if (full)
-+	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibrariesNix, full);
-+	  if (part)
-+	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemLibrariesNix, part);	  
-+
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemLibraries);
- 	  if (full)
- 	    ADD_PATH(NSSystemDomainMask, gnustepSystemLibraries, full);
-@@ -2560,6 +2687,12 @@
- 	  if (part)
- 	    ADD_PATH(NSNetworkDomainMask, gnustepNetworkTools, part);
- 
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemToolsNix);
-+	  if (full)
-+	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemToolsNix, full);
-+	  if (part)
-+	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemToolsNix, part);
-+
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemTools);
- 	  if (full)
- 	    ADD_PATH(NSSystemDomainMask, gnustepSystemTools, full);
-@@ -2602,6 +2735,18 @@
- 	  if (part)
- 	    ADD_PATH(NSNetworkDomainMask, gnustepNetworkAdminTools, part);
- 
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix);
-+	  if (full)
-+	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix, full);
-+	  if (part)
-+	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix, part);
-+
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix);
-+	  if (full)
-+	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix, full);
-+	  if (part)
-+	    ADD_PATH_NIX(NSSystemDomainMask, gnustepSystemAdminToolsNix, part);
-+	  
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemAdminTools);
- 	  if (full)
- 	    ADD_PATH(NSSystemDomainMask, gnustepSystemAdminTools, full);
-@@ -2615,6 +2760,7 @@
- 	  ADD_PLATFORM_PATH(NSUserDomainMask, gnustepUserWebApps);
- 	  ADD_PLATFORM_PATH(NSLocalDomainMask, gnustepLocalWebApps);
- 	  ADD_PLATFORM_PATH(NSNetworkDomainMask, gnustepNetworkWebApps);
-+	  ADD_PLATFORM_PATH_NIX(NSSystemDomainMask, gnustepSystemWebAppsNix);
- 	  ADD_PLATFORM_PATH(NSSystemDomainMask, gnustepSystemWebApps);
- 	}
- 	break;
-@@ -2622,6 +2768,8 @@
- 
- #undef ADD_PATH
- #undef ADD_PLATFORM_PATH
-+#undef ADD_PATH_NIX
-+#undef ADD_PLATFORM_PATH_NIX
- 
-   count = [paths count];
-   for (i = 0; i < count; i++)
diff --git a/pkgs/desktops/gnustep/default.nix b/pkgs/desktops/gnustep/default.nix
deleted file mode 100644
index 53040ace672d..000000000000
--- a/pkgs/desktops/gnustep/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ newScope
-, llvmPackages
-}:
-
-let
-  callPackage = newScope self;
-
-  self = {
-    stdenv = llvmPackages.stdenv;
-
-    wrapGNUstepAppsHook = callPackage ./wrapGNUstepAppsHook.nix {};
-
-    make = callPackage ./make {};
-
-    libobjc = callPackage ./libobjc2 {};
-    base = callPackage ./base {};
-    back = callPackage ./back {};
-    gui = callPackage ./gui {};
-
-    gorm = callPackage ./gorm {};
-    projectcenter = callPackage ./projectcenter {};
-    system_preferences = callPackage ./systempreferences {};
-    gworkspace = callPackage ./gworkspace {};
-  };
-
-in self
diff --git a/pkgs/desktops/gnustep/gorm/default.nix b/pkgs/desktops/gnustep/gorm/default.nix
deleted file mode 100644
index 59c9c729f8be..000000000000
--- a/pkgs/desktops/gnustep/gorm/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  base,
-  back,
-  make,
-  wrapGNUstepAppsHook,
-  gui,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gorm";
-  version = "1.4.0";
-
-  src = fetchzip {
-    url = "ftp://ftp.gnustep.org/pub/gnustep/dev-apps/gorm-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-B7NNRA3qA2PFbb03m58EBBONuIciLf6eU+YSR0qvaCo=";
-  };
-
-  nativeBuildInputs = [
-    make
-    wrapGNUstepAppsHook
-  ];
-  buildInputs = [
-    base
-    back
-    gui
-  ];
-
-  meta = {
-    description = "Graphical Object Relationship Modeller is an easy-to-use interface designer for GNUstep";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
-    mainProgram = "Gorm";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      matthewbauer
-      dblsaiko
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnustep/gui/default.nix b/pkgs/desktops/gnustep/gui/default.nix
deleted file mode 100644
index 34694caf310a..000000000000
--- a/pkgs/desktops/gnustep/gui/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  make,
-  wrapGNUstepAppsHook,
-  fetchzip,
-  base,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "0.31.1";
-  pname = "gnustep-gui";
-
-  src = fetchzip {
-    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-gui-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-+4XEJ6PKpantbIbyNroFMaNBTFffkuW/ajSocGQO9Mo=";
-  };
-
-  nativeBuildInputs = [
-    make
-    wrapGNUstepAppsHook
-  ];
-  buildInputs = [ base ];
-
-  patches = [
-    ./fixup-all.patch
-  ];
-  meta = {
-    changelog = "https://github.com/gnustep/libs-gui/releases/tag/gui-${
-      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }";
-    description = "GUI class library of GNUstep";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      matthewbauer
-      dblsaiko
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnustep/gui/fixup-all.patch b/pkgs/desktops/gnustep/gui/fixup-all.patch
deleted file mode 100644
index 4b412db409ae..000000000000
--- a/pkgs/desktops/gnustep/gui/fixup-all.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-diff -r -u gnustep-gui-0.24.0/GNUmakefile.postamble gnustep-gui-0.24.0.patched/GNUmakefile.postamble
---- gnustep-gui-0.24.0/GNUmakefile.postamble	2010-05-17 22:38:59.000000000 +0600
-+++ gnustep-gui-0.24.0.patched/GNUmakefile.postamble	2014-12-01 13:44:05.000000000 +0600
-@@ -40,20 +40,20 @@
- # The following rule is important mainly for packaging, because in that case 
- # you install into a fake system tree, and the directory is not there.
- #
--$(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional:
--	$(MKDIRS) $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional
-+$(DESTDIR_GNUSTEP_MAKEFILES)/Additional:
-+	$(MKDIRS) $(DESTDIR_GNUSTEP_MAKEFILES)/Additional
- 
- # Things to do before installing
--before-install:: $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional
-+before-install:: $(DESTDIR_GNUSTEP_MAKEFILES)/Additional
- 	$(INSTALL_DATA) gui.make \
--	   $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional/gui.make
-+	   $(DESTDIR_GNUSTEP_MAKEFILES)/Additional/gui.make
- 
- # Things to do after installing
- # after-install::
- 
- # Things to do before uninstalling
-  before-uninstall::
--	rm -f $(DESTDIR)$(GNUSTEP_MAKEFILES)/Additional/gui.make
-+	rm -f $(DESTDIR_GNUSTEP_MAKEFILES)/Additional/gui.make
- 
- # Things to do after uninstalling
- # after-uninstall::
-diff -r -u gnustep-gui-0.24.0/TextConverters/RTF/GNUmakefile.preamble gnustep-gui-0.24.0.patched/TextConverters/RTF/GNUmakefile.preamble
---- gnustep-gui-0.24.0/TextConverters/RTF/GNUmakefile.preamble	2008-06-10 10:01:49.000000000 +0600
-+++ gnustep-gui-0.24.0.patched/TextConverters/RTF/GNUmakefile.preamble	2014-12-01 13:02:11.000000000 +0600
-@@ -49,7 +49,7 @@
- ADDITIONAL_INCLUDE_DIRS +=-I../../Headers/Additions -I../../Headers
- 
- # Additional LDFLAGS to pass to the linker
--#ADDITIONAL_LDFLAGS += 
-+ADDITIONAL_LDFLAGS += -lgnustep-gui
- 
- # Additional library directories the linker should search
- ADDITIONAL_LIB_DIRS += -L../../Source/$(GNUSTEP_OBJ_DIR)
-diff -r -u gnustep-gui-0.24.0/Tools/GNUmakefile.preamble gnustep-gui-0.24.0.patched/Tools/GNUmakefile.preamble
---- gnustep-gui-0.24.0/Tools/GNUmakefile.preamble	2006-02-22 12:43:48.000000000 +0600
-+++ gnustep-gui-0.24.0.patched/Tools/GNUmakefile.preamble	2014-12-01 12:52:41.000000000 +0600
-@@ -32,9 +32,11 @@
- ADDITIONAL_LIB_DIRS += -L../Source/$(GNUSTEP_OBJ_DIR) -L../Model/$(GNUSTEP_OBJ_DIR)
- 
- # Additional libraries when linking tools
-+make_services_TOOL_LIBS += -lgnustep-base
- gpbs_TOOL_LIBS += -lgnustep-gui $(SYSTEM_LIBS)
- set_show_service_TOOL_LIBS += -lgnustep-gui $(SYSTEM_LIBS)
- gopen_TOOL_LIBS += -lgnustep-gui $(SYSTEM_LIBS)
-+gclose_TOOL_LIBS += -lgnustep-base
- gcloseall_TOOL_LIBS += -lgnustep-gui $(SYSTEM_LIBS)
- GSspell_TOOL_LIBS += $(ADDITIONAL_DEPENDS)
- 
diff --git a/pkgs/desktops/gnustep/gworkspace/default.nix b/pkgs/desktops/gnustep/gworkspace/default.nix
deleted file mode 100644
index 92f60105d1c8..000000000000
--- a/pkgs/desktops/gnustep/gworkspace/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  back,
-  base,
-  gui,
-  make,
-  wrapGNUstepAppsHook,
-  fetchurl,
-  system_preferences,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gworkspace";
-  version = "1.0.0";
-
-  src = fetchurl {
-    url = "ftp://ftp.gnustep.org/pub/gnustep/usr-apps/gworkspace-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-M7dV7RVatw8gdYHQlRi5wNBd6MGT9GqW04R/DoKNu6I=";
-  };
-
-  # additional dependencies:
-  # - PDFKit framework from http://gap.nongnu.org/
-  # - TODO: to --enable-gwmetadata, need libDBKit as well as sqlite!
-  nativeBuildInputs = [
-    make
-    wrapGNUstepAppsHook
-  ];
-  buildInputs = [
-    back
-    base
-    gui
-    system_preferences
-  ];
-  configureFlags = [ "--with-inotify" ];
-
-  meta = {
-    description = "Workspace manager for GNUstep";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
-    mainProgram = "GWorkspace";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      matthewbauer
-      dblsaiko
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnustep/libobjc2/default.nix b/pkgs/desktops/gnustep/libobjc2/default.nix
deleted file mode 100644
index 06e0b45095c0..000000000000
--- a/pkgs/desktops/gnustep/libobjc2/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  robin-map,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libobjc2";
-  version = "2.2.1";
-
-  src = fetchFromGitHub {
-    owner = "gnustep";
-    repo = "libobjc2";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-+NP214bbisk7dCFAHaxnhNOfC/0bZLp8Dd2A9F2vK+s=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ robin-map ];
-
-  cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" ];
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Objective-C runtime for use with GNUstep";
-    homepage = "https://gnustep.github.io/";
-    license = licenses.mit;
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      matthewbauer
-      dblsaiko
-    ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/desktops/gnustep/make/GNUstep.conf b/pkgs/desktops/gnustep/make/GNUstep.conf
deleted file mode 100644
index f4e0e3b81629..000000000000
--- a/pkgs/desktops/gnustep/make/GNUstep.conf
+++ /dev/null
@@ -1,126 +0,0 @@
-# These GNUSTEP_*_ROOT variables are obsolete, and will be removed.
-#GNUSTEP_SYSTEM_ROOT=/nix/store/ky64z3j9l18wjcssb9pxnc792ihh3bvw-gnustep-make-2.6.6/System
-#GNUSTEP_LOCAL_ROOT=/nix/store/ky64z3j9l18wjcssb9pxnc792ihh3bvw-gnustep-make-2.6.6/Local
-#GNUSTEP_NETWORK_ROOT=/nix/store/ky64z3j9l18wjcssb9pxnc792ihh3bvw-gnustep-make-2.6.6/Network
-
-# The name of the user config file.  This file can override
-# some settings in this file.  Usually used by users that want
-# to install things into their GNUstep user domain and/or have
-# many such domains.
-GNUSTEP_USER_CONFIG_FILE=.GNUstep.conf
-
-# The name of the user directory, if any.  This is obsolete,
-# and will be removed.
-GNUSTEP_USER_DIR=GNUstep
-
-# The name of the user directory where defaults (eg, preferences) are
-# stored.  If it does not start with a '/', it will be considered
-# relative to the user home directory.
-GNUSTEP_USER_DEFAULTS_DIR=GNUstep/Defaults
-
-
-# This is where the gnustep-make Makefiles are installed.
-# Traditionally, this is /usr/GNUstep/System/Library/Makefiles
-GNUSTEP_MAKEFILES=@gnustepMakefiles@
-
-# This is where the user home directories are.  Only used to provide
-# NSUserDirectory in gnustep-base.  Never used anywhere else.
-GNUSTEP_SYSTEM_USERS_DIR=/home
-GNUSTEP_NETWORK_USERS_DIR=/home
-GNUSTEP_LOCAL_USERS_DIR=/home
-
-
-# This is where System GUI Applications get installed.
-# Traditionally it is /usr/GNUstep/System/Applications.
-GNUSTEP_SYSTEM_APPS=@systemApps@
-
-# This is where System GUI Applications that only the
-# Administrator can use get installed.
-# Traditionally it is /usr/GNUstep/System/Applications/Admin.
-GNUSTEP_SYSTEM_ADMIN_APPS=@systemAdminApps@
-
-# This is where System Web Applications (GSWeb, SOPE) get
-# installed.
-# Traditionally it is /usr/GNUstep/System/Library/WebApplications.
-GNUSTEP_SYSTEM_WEB_APPS=@systemWebApps@
-
-# This is where System Command-Line Tools get installed.
-# Traditionally it is /usr/GNUstep/System/Tools.
-GNUSTEP_SYSTEM_TOOLS=@systemTools@
-
-# This is where System Command-Line Tools that only the
-# Administrator can use get installed.  Important: this
-# should not be in the PATH of normal users.
-# Traditionally it is /usr/GNUstep/System/Tools/Admin.
-GNUSTEP_SYSTEM_ADMIN_TOOLS=@systemAdminTools@
-
-# This is where System resources get installed.  This directory will
-# contain a lot of executable code since *step traditionally likes to
-# bundle executables and resources together.
-# Traditionally it is /usr/GNUstep/System/Library.
-GNUSTEP_SYSTEM_LIBRARY=@systemLibrary@
-
-# This is where System headers get installed.  They are the
-# library .h headers.
-# Traditionally it is /usr/GNUstep/System/Library/Headers.
-GNUSTEP_SYSTEM_HEADERS=@systemHeaders@
-
-# This is where System libraries get installed.  By libraries we mean
-# the shared/static object files that you can link into programs.
-# Traditionally it is /usr/GNUstep/System/Library/Libraries.
-GNUSTEP_SYSTEM_LIBRARIES=@systemLibraries@
-
-# This is where System documentation get installed.  This is known
-# not to contain any executable, so we keep it separate.
-# Traditionally it is /usr/GNUstep/System/Library/Documentation.
-GNUSTEP_SYSTEM_DOC=@systemDoc@
-
-# This is where System man pages get installed.
-# Traditionally it is /usr/GNUstep/System/Library/Documentation/man.
-GNUSTEP_SYSTEM_DOC_MAN=@systemDocMan@
-
-# This is where System info pages get installed.
-# Traditionally it is /usr/GNUstep/System/Library/Documentation/info.
-GNUSTEP_SYSTEM_DOC_INFO=@systemDocInfo@
-
-
-GNUSTEP_NETWORK_APPS=@systemApps@
-GNUSTEP_NETWORK_ADMIN_APPS=@systemAdminApps@
-GNUSTEP_NETWORK_WEB_APPS=@systemWebApps@
-GNUSTEP_NETWORK_TOOLS=@systemTools@
-GNUSTEP_NETWORK_ADMIN_TOOLS=@systemAdminTools@
-GNUSTEP_NETWORK_LIBRARY=@systemLibrary@
-GNUSTEP_NETWORK_HEADERS=@systemHeaders@
-GNUSTEP_NETWORK_LIBRARIES=@systemLibraries@
-GNUSTEP_NETWORK_DOC=@systemDoc@
-GNUSTEP_NETWORK_DOC_MAN=@systemDocMan@
-GNUSTEP_NETWORK_DOC_INFO=@systemDocInfo@
-
-GNUSTEP_LOCAL_APPS=@systemApps@
-GNUSTEP_LOCAL_ADMIN_APPS=@systemAdminApps@
-GNUSTEP_LOCAL_WEB_APPS=@systemWebApps@
-GNUSTEP_LOCAL_TOOLS=@systemTools@
-GNUSTEP_LOCAL_ADMIN_TOOLS=@systemAdminTools@
-GNUSTEP_LOCAL_LIBRARY=@systemLibrary@
-GNUSTEP_LOCAL_HEADERS=@systemHeaders@
-GNUSTEP_LOCAL_LIBRARIES=@systemLibraries@
-GNUSTEP_LOCAL_DOC=@systemDoc@
-GNUSTEP_LOCAL_DOC_MAN=@systemDocMan@
-GNUSTEP_LOCAL_DOC_INFO=@systemDocInfo@
-
-# Important: settings in the User should normally be relative paths,
-# and will be interpreted as relative to the user's directory.  This
-# allows each user to have their own domain to install things.  You
-# can set them to be absolute, mostly if you want to disable them
-# by setting them equal to the ones in the Network domain.
-GNUSTEP_USER_DIR_APPS=GNUstep/Applications
-GNUSTEP_USER_DIR_ADMIN_APPS=GNUstep/Applications/Admin
-GNUSTEP_USER_DIR_WEB_APPS=GNUstep/WebApplications
-GNUSTEP_USER_DIR_TOOLS=GNUstep/Tools
-GNUSTEP_USER_DIR_ADMIN_TOOLS=GNUstep/Tools/Admin
-GNUSTEP_USER_DIR_LIBRARY=GNUstep/Library
-GNUSTEP_USER_DIR_HEADERS=GNUstep/Library/Headers
-GNUSTEP_USER_DIR_LIBRARIES=GNUstep/Library/Libraries
-GNUSTEP_USER_DIR_DOC=GNUstep/Library/Documentation
-GNUSTEP_USER_DIR_DOC_MAN=GNUstep/Library/Documentation/man
-GNUSTEP_USER_DIR_DOC_INFO=GNUstep/Library/Documentation/info
diff --git a/pkgs/desktops/gnustep/make/default.nix b/pkgs/desktops/gnustep/make/default.nix
deleted file mode 100644
index d29cc55c56a5..000000000000
--- a/pkgs/desktops/gnustep/make/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  which,
-  libobjc,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnustep-make";
-  version = "2.9.2";
-
-  src = fetchurl {
-    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-make-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-9UDfnw4drrPSOwjhSyBLKkbx0KQAXLFxyVMjQTgG5OE=";
-  };
-
-  configureFlags = [
-    "--with-layout=fhs-system"
-    "--disable-install-p"
-    "--with-config-file=${placeholder "out"}/etc/GNUstep/GNUstep.conf"
-  ];
-
-  makeFlags = [
-    "GNUSTEP_INSTALLATION_DOMAIN=SYSTEM"
-  ];
-
-  buildInputs = [ libobjc ];
-
-  propagatedBuildInputs = [ which ];
-
-  patches = [ ./fixup-paths.patch ];
-  setupHook = ./setup-hook.sh;
-
-  meta = {
-    changelog = "https://github.com/gnustep/tools-make/releases/tag/make-${
-      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }";
-    description = "Build manager for GNUstep";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      matthewbauer
-      dblsaiko
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/desktops/gnustep/make/fixup-paths.patch b/pkgs/desktops/gnustep/make/fixup-paths.patch
deleted file mode 100644
index b5eb093ad964..000000000000
--- a/pkgs/desktops/gnustep/make/fixup-paths.patch
+++ /dev/null
@@ -1,197 +0,0 @@
-diff -r -u gnustep-make-2.6.6/common.make gnustep-make-2.6.6.patched/common.make
---- gnustep-make-2.6.6/common.make	2013-03-04 17:21:55.000000000 +0600
-+++ gnustep-make-2.6.6.patched/common.make	2015-01-18 14:36:25.000000000 +0600
-@@ -135,7 +135,9 @@
- endif
- # Then include makefiles with flags/config options installed by the 
- # libraries themselves
---include $(GNUSTEP_MAKEFILES)/Additional/*.make
-+ifneq ($(NIX_GNUSTEP_MAKEFILES_ADDITIONAL),)
-+include $(NIX_GNUSTEP_MAKEFILES_ADDITIONAL)
-+endif
- 
- #
- # Determine target specific settings
-diff -r -u gnustep-make-2.6.6/GNUmakefile.in gnustep-make-2.6.6.patched/GNUmakefile.in
---- gnustep-make-2.6.6/GNUmakefile.in	2013-09-20 12:13:15.000000000 +0600
-+++ gnustep-make-2.6.6.patched/GNUmakefile.in	2014-12-07 20:35:27.000000000 +0600
-@@ -173,7 +173,6 @@
- 		"$(makedir)/$(GNUSTEP_TARGET_CPU)" \
- 		"$(makedir)/$(GNUSTEP_TARGET_DIR)" \
- 		"$(makedir)/$(GNUSTEP_TARGET_LDIR)" \
--		"$(makedir)/Additional" \
- 		"$(makedir)/Auxiliary" \
- 		"$(makedir)/Master" \
- 		"$(makedir)/Instance" \
-@@ -314,7 +313,6 @@
- 	-rmdir "$(makedir)/Instance"
- 	-rmdir "$(makedir)/Master"
- 	-rmdir "$(makedir)/Auxiliary"
--	-rmdir "$(makedir)/Additional"
- 	-rmdir "$(makedir)/$(GNUSTEP_TARGET_LDIR)"
- 	-rmdir "$(makedir)/$(GNUSTEP_TARGET_DIR)"
- 	-rmdir "$(makedir)/$(GNUSTEP_TARGET_CPU)"
-diff -r -u gnustep-make-2.6.6/gnustep-config.in gnustep-make-2.6.6.patched/gnustep-config.in
---- gnustep-make-2.6.6/gnustep-config.in	2013-07-02 16:06:24.000000000 +0600
-+++ gnustep-make-2.6.6.patched/gnustep-config.in	2014-12-09 21:29:49.000000000 +0600
-@@ -66,6 +66,7 @@
-     echo "    --variable=OBJCXX"
-     echo "    --variable=GNUMAKE"
-     echo "    --variable=GNUSTEP_MAKEFILES"
-+    echo "    --variable=NIX_GNUSTEP_MAKEFILES_ADDITIONAL"
-     echo "    --variable=GNUSTEP_USER_DEFAULTS_DIR"
-     echo "    --variable=GNUSTEP_HOST"
-     echo "    --variable=GNUSTEP_HOST_CPU"
-@@ -153,6 +154,8 @@
- 
- export GNUSTEP_MAKEFILES
- 
-+export NIX_GNUSTEP_MAKEFILES_ADDITIONAL
-+
- #
- # If all they want to know if GNUSTEP_MAKEFILES or anything that
- # we can compute only using GNUSTEP_MAKEFILES, we can print it out
-@@ -168,6 +171,8 @@
-               exit 0;;
-   --variable=GNUSTEP_MAKEFILES) echo "$GNUSTEP_MAKEFILES"
-               exit 0;;
-+  --variable=NIX_GNUSTEP_MAKEFILES_ADDITIONAL) echo "$NIX_GNUSTEP_MAKEFILES_ADDITIONAL"
-+              exit 0;;
-   --variable=GNUMAKE) echo "@GNUMAKE@"
-               exit 0;;
-   --debug-flags) @GNUMAKE@ -s -f "$GNUSTEP_MAKEFILES/empty.make" print-gnustep-make-objc-flags quiet=yes debug=yes 2>/dev/null
-Only in gnustep-make-2.6.6.patched: gnustep-config.in~
-diff -r -u gnustep-make-2.6.6/GNUstep.csh.in gnustep-make-2.6.6.patched/GNUstep.csh.in
---- gnustep-make-2.6.6/GNUstep.csh.in	2011-05-03 13:40:10.000000000 +0600
-+++ gnustep-make-2.6.6.patched/GNUstep.csh.in	2014-12-09 20:14:05.000000000 +0600
-@@ -130,6 +130,10 @@
-   setenv GNUSTEP_MAKEFILES "@GNUSTEP_MAKEFILES@"
- endif
- 
-+if ( ! ${?NIX_GNUSTEP_MAKEFILES_ADDITIONAL} ) then
-+  setenv NIX_GNUSTEP_MAKEFILES_ADDITIONAL "@NIX_GNUSTEP_MAKEFILES_ADDITIONAL@"
-+endif
-+
- if ( "${GNUSTEP_MAKE_STRICT_V2_MODE}" == "yes" ) then
-   unsetenv GNUSTEP_USER_DIR
-   unsetenv GNUSTEP_USER_ROOT
-Only in gnustep-make-2.6.6.patched: GNUstep.csh.in~
-diff -r -u gnustep-make-2.6.6/GNUstep.sh.in gnustep-make-2.6.6.patched/GNUstep.sh.in
---- gnustep-make-2.6.6/GNUstep.sh.in	2012-02-21 20:21:38.000000000 +0600
-+++ gnustep-make-2.6.6.patched/GNUstep.sh.in	2015-01-18 14:48:09.000000000 +0600
-@@ -173,7 +173,6 @@
- fi
- export GNUSTEP_MAKEFILES
- 
--
- if [ "$GNUSTEP_MAKE_STRICT_V2_MODE" = "yes" ]; then
-   # Make sure this is never set in gnustep-make v2 strict mode; it
-   # might have been set in the config file.
-@@ -300,7 +299,7 @@
- # for each duplicate.  When there are many duplicates it's faster to
- # use print_unique_pathlist.sh first to remove them and skip the
- # echos+greps later.
--GNUSTEP_TOOLS_PATHLIST=`$GNUSTEP_MAKEFILES/print_unique_pathlist.sh "$GNUSTEP_USER_TOOLS" "$GNUSTEP_LOCAL_TOOLS" "$GNUSTEP_NETWORK_TOOLS" "$GNUSTEP_SYSTEM_TOOLS" $fixup_paths`
-+GNUSTEP_TOOLS_PATHLIST=$NIX_GNUSTEP_SYSTEM_TOOLS
- 
- # Now, we check the paths in GNUSTEP_*_ADMIN_TOOLS.  These paths
- # should only be used by Administrators -- normal users don't have
-@@ -313,7 +312,7 @@
- 
- # So we examine GNUSTEP_*_ADMIN_TOOLS; if we find any path in that
- # list that exists and that we can write to, we add it to our PATH.
--for dir in "$GNUSTEP_SYSTEM_ADMIN_TOOLS" "$GNUSTEP_NETWORK_ADMIN_TOOLS" "$GNUSTEP_LOCAL_ADMIN_TOOLS" "$GNUSTEP_USER_ADMIN_TOOLS"; do
-+for dir in $(echo "$NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS" | tr ":" "\n"); do
-   if [ -d "$dir"  -a  -w "$dir" ]; then
-     # Only add the new dir if it's not already in GNUSTEP_TOOLS_PATHLIST
-     if (echo ":${GNUSTEP_TOOLS_PATHLIST}:" \
-@@ -356,7 +355,7 @@
- export PATH
- 
- # Determine the library paths
--GNUSTEP_LIBRARIES_PATHLIST=`$GNUSTEP_MAKEFILES/print_unique_pathlist.sh "$GNUSTEP_USER_LIBRARIES" "$GNUSTEP_LOCAL_LIBRARIES" "$GNUSTEP_NETWORK_LIBRARIES" "$GNUSTEP_SYSTEM_LIBRARIES" $fixup_paths`
-+GNUSTEP_LIBRARIES_PATHLIST=$NIX_GNUSTEP_SYSTEM_LIBRARIES
- 
- old_IFS="$IFS"
- IFS=:
-@@ -486,7 +485,7 @@
- #
- # Setup Java CLASSPATH and Guile GUILE_LOAD_PATH
- #
--GNUSTEP_LIBRARY_PATHLIST=`$GNUSTEP_MAKEFILES/print_unique_pathlist.sh "$GNUSTEP_USER_LIBRARY" "$GNUSTEP_LOCAL_LIBRARY" "$GNUSTEP_NETWORK_LIBRARY" "$GNUSTEP_SYSTEM_LIBRARY" $fixup_paths`
-+GNUSTEP_LIBRARY_PATHLIST=$NIX_GNUSTEP_SYSTEM_LIBRARY
- 
- old_IFS="$IFS"
- IFS=:
-@@ -526,7 +525,7 @@
- # xxx/Library/Documentation/info, are found by the info browsing
- # programs.  To get this effect, we add those paths to INFOPATH.
- #
--GNUSTEP_INFO_PATHLIST=`$GNUSTEP_MAKEFILES/print_unique_pathlist.sh "$GNUSTEP_USER_DOC_INFO" "$GNUSTEP_LOCAL_DOC_INFO" "$GNUSTEP_NETWORK_DOC_INFO" "$GNUSTEP_SYSTEM_DOC_INFO" $fixup_paths`
-+GNUSTEP_INFO_PATHLIST=$NIX_GNUSTEP_SYSTEM_DOC_INFO
- old_IFS="$IFS"
- IFS=:
- for dir in $GNUSTEP_INFO_PATHLIST; do
-@@ -559,6 +558,7 @@
- 
-   unset GNUSTEP_KEEP_CONFIG_FILE GNUSTEP_KEEP_USER_CONFIG_FILE
- 
-+  
-   export GNUSTEP_CONFIG_FILE GNUSTEP_USER_CONFIG_FILE
- 
-   export GNUSTEP_USER_DEFAULTS_DIR
-diff -r -u gnustep-make-2.6.6/GNUstep-strict-v2.conf.in gnustep-make-2.6.6.patched/GNUstep-strict-v2.conf.in
---- gnustep-make-2.6.6/GNUstep-strict-v2.conf.in	2008-01-15 20:35:36.000000000 +0600
-+++ gnustep-make-2.6.6.patched/GNUstep-strict-v2.conf.in	2014-12-07 22:04:56.000000000 +0600
-@@ -47,7 +47,6 @@
- # Traditionally, this is /usr/GNUstep/System/Library/Makefiles
- GNUSTEP_MAKEFILES=@GNUSTEP_MAKEFILES@
- 
--
- # This is where the user home directories are.  Only used to provide
- # NSUserDirectory in gnustep-base.  Never used anywhere else.
- GNUSTEP_SYSTEM_USERS_DIR=@GNUSTEP_SYSTEM_USERS_DIR@
-diff -r -u gnustep-make-2.6.6/library-combo.make gnustep-make-2.6.6.patched/library-combo.make
---- gnustep-make-2.6.6/library-combo.make	2012-02-21 19:53:02.000000000 +0600
-+++ gnustep-make-2.6.6.patched/library-combo.make	2014-12-09 20:15:05.000000000 +0600
-@@ -142,7 +142,7 @@
- #
- # Third-party foundations not using make package
- # Our own foundation will install a base.make file into 
--# $GNUSTEP_MAKEFILES/Additional/ to set the needed flags
-+# $NIX_GNUSTEP_MAKEFILES_ADDITIONAL to set the needed flags
- #
- ifeq ($(FOUNDATION_LIB), nx)
-   # -framework Foundation is used both to find headers, and to link
-@@ -166,7 +166,7 @@
- 
- #
- # FIXME - Ask Helge to move this inside his libFoundation, and have 
--# it installed as a $(GNUSTEP_MAKEFILES)/Additional/libFoundation.make
-+# it installed as a $(NIX_GNUSTEP_MAKEFILES_ADDITIONAL)/libFoundation.make
- #
- ifeq ($(FOUNDATION_LIB),fd)
-   -include $(GNUSTEP_MAKEFILES)/libFoundation.make
-@@ -193,7 +193,7 @@
- GUI_LIBS = 
- #
- # Third-party GUI libraries - our own sets its flags into 
--# $(GNUSTEP_MAKEFILES)/Additional/gui.make
-+# $(NIX_GNUSTEP_MAKEFILES_ADDITIONAL)/gui.make
- #
- ifeq ($(GUI_LIB), nx)
-   GUI_DEFINE = -DNeXT_GUI_LIBRARY=1
-diff -r -u gnustep-make-2.6.6/rules.make gnustep-make-2.6.6.patched/rules.make
---- gnustep-make-2.6.6/rules.make	2013-07-04 16:05:44.000000000 +0600
-+++ gnustep-make-2.6.6.patched/rules.make	2014-12-09 21:31:04.000000000 +0600
-@@ -667,7 +667,9 @@
- 	exit 1$(END_ECHO)
- endif
- 
--$(GNUSTEP_MAKEFILES)/Additional/*.make: ;
-+ifneq ($(NIX_GNUSTEP_MAKEFILES_ADDITIONAL),)
-+$(NIX_GNUSTEP_MAKEFILES_ADDITIONAL): ;
-+endif
- 
- $(GNUSTEP_MAKEFILES)/Master/*.make: ;
- 
diff --git a/pkgs/desktops/gnustep/make/setup-hook.sh b/pkgs/desktops/gnustep/make/setup-hook.sh
deleted file mode 100644
index 202084cc671d..000000000000
--- a/pkgs/desktops/gnustep/make/setup-hook.sh
+++ /dev/null
@@ -1,71 +0,0 @@
-# this path is used by some packages to install additional makefiles
-export DESTDIR_GNUSTEP_MAKEFILES=$out/share/GNUstep/Makefiles
-
-addGnustepInstallFlags() {
-    installFlagsArray=( \
-      "GNUSTEP_INSTALLATION_DOMAIN=SYSTEM" \
-      "GNUSTEP_SYSTEM_APPS=${!outputLib}/lib/GNUstep/Applications" \
-      "GNUSTEP_SYSTEM_ADMIN_APPS=${!outputLib}/lib/GNUstep/Applications" \
-      "GNUSTEP_SYSTEM_WEB_APPS=${!outputLib}/lib/GNUstep/WebApplications" \
-      "GNUSTEP_SYSTEM_TOOLS=${!outputBin}/bin" \
-      "GNUSTEP_SYSTEM_ADMIN_TOOLS=${!outputBin}/sbin" \
-      "GNUSTEP_SYSTEM_LIBRARY=${!outputLib}/lib/GNUstep" \
-      "GNUSTEP_SYSTEM_HEADERS=${!outputInclude}/include" \
-      "GNUSTEP_SYSTEM_LIBRARIES=${!outputLib}/lib" \
-      "GNUSTEP_SYSTEM_DOC=${!outputDoc}/share/GNUstep/Documentation" \
-      "GNUSTEP_SYSTEM_DOC_MAN=${!outputMan}/share/man" \
-      "GNUSTEP_SYSTEM_DOC_INFO=${!outputInfo}/share/info" \
-    )
-}
-
-appendToVar preInstallPhases addGnustepInstallFlags
-
-addGNUstepEnvVars() {
-    local filename
-
-    gsAddToSearchPath() {
-        if [[ -d "$2" && "${!1-}" != *"$2"* ]]; then
-            addToSearchPath "$1" "$2"
-        fi
-    }
-
-    gsAddToIncludeSearchPath() {
-        local -n ref="$1"
-
-        # NOTE: contrary to the one in wrapGNUstepAppsHook, use -e here instead of -d since it's also used for the makefiles
-        if [[ -e "$2" && "${ref-}" != *"$2"* ]]; then
-            if [[ "${ref-}" != "" ]]; then
-                ref+=" "
-            fi
-
-            ref+="$2"
-        fi
-    }
-
-    for filename in $1/share/GNUstep/Makefiles/Additional/*.make ; do
-        gsAddToIncludeSearchPath NIX_GNUSTEP_MAKEFILES_ADDITIONAL "$filename"
-    done
-
-    export NIX_GNUSTEP_MAKEFILES_ADDITIONAL
-
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$1/lib/GNUstep/Applications"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$1/lib/GNUstep/Applications"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$1/lib/GNUstep/WebApplications"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$1/bin"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$1/sbin"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$1/lib/GNUstep"
-    gsAddToIncludeSearchPath NIX_GNUSTEP_SYSTEM_HEADERS "$1/include"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$1/lib"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$1/share/GNUstep/Documentation"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$1/share/man"
-    gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$1/share/info"
-}
-addEnvHooks "$targetOffset" addGNUstepEnvVars
-
-gsmakeSetup() {
-    export GNUSTEP_MAKEFILES="$(gnustep-config --variable=GNUSTEP_MAKEFILES)"
-
-    . $GNUSTEP_MAKEFILES/GNUstep.sh
-}
-
-preConfigureHooks+=(gsmakeSetup)
diff --git a/pkgs/desktops/gnustep/projectcenter/default.nix b/pkgs/desktops/gnustep/projectcenter/default.nix
deleted file mode 100644
index b93b5f073b6a..000000000000
--- a/pkgs/desktops/gnustep/projectcenter/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  make,
-  wrapGNUstepAppsHook,
-  base,
-  back,
-  gui,
-  gorm,
-  gnumake,
-  gdb,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "projectcenter";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "gnustep";
-    repo = "apps-projectcenter";
-    rev = "projectcenter-${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-uXT2UUvMZNc6Fqi2BUXQimbZk8b3IqXzB+A2btBOmms=";
-  };
-
-  nativeBuildInputs = [
-    make
-    wrapGNUstepAppsHook
-  ];
-
-  # NOTE: need a patch for ProjectCenter to help it locate some necessary tools:
-  # 1. Framework/PCProjectLauncher.m, locate gdb (say among NIX_GNUSTEP_SYSTEM_TOOLS)
-  # 2. Framework/PCProjectBuilder.m, locate gmake (similar)
-  propagatedBuildInputs = [
-    base
-    back
-    gui
-    gnumake
-    gdb
-    gorm
-  ];
-
-  meta = {
-    description = "GNUstep's integrated development environment";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
-    mainProgram = "ProjectCenter";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      matthewbauer
-      dblsaiko
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnustep/systempreferences/default.nix b/pkgs/desktops/gnustep/systempreferences/default.nix
deleted file mode 100644
index d9262af36191..000000000000
--- a/pkgs/desktops/gnustep/systempreferences/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  make,
-  wrapGNUstepAppsHook,
-  back,
-  base,
-  gui,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "system-preferences";
-  version = "1.2.0";
-
-  src = fetchurl {
-    url = "ftp://ftp.gnustep.org/pub/gnustep/usr-apps/SystemPreferences-${finalAttrs.version}.tar.gz";
-    sha256 = "1fg7c3ihfgvl6n21rd17fs9ivx3l8ps874m80vz86n1callgs339";
-  };
-
-  nativeBuildInputs = [
-    make
-    wrapGNUstepAppsHook
-  ];
-  buildInputs = [
-    back
-    base
-    gui
-  ];
-
-  meta = {
-    description = "Settings manager for the GNUstep environment and its applications";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
-    mainProgram = "SystemPreferences";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      matthewbauer
-      dblsaiko
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnustep/wrapGNUstepAppsHook.nix b/pkgs/desktops/gnustep/wrapGNUstepAppsHook.nix
deleted file mode 100644
index 8a2339ddeb52..000000000000
--- a/pkgs/desktops/gnustep/wrapGNUstepAppsHook.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{makeBinaryWrapper, makeSetupHook}:
-
-makeSetupHook
-  {
-    name = "wrapGNUstepAppsHook";
-    propagatedBuildInputs = [makeBinaryWrapper];
-  }
-  ./wrapGNUstepAppsHook.sh
diff --git a/pkgs/desktops/gnustep/wrapGNUstepAppsHook.sh b/pkgs/desktops/gnustep/wrapGNUstepAppsHook.sh
deleted file mode 100644
index 8218ff1e7746..000000000000
--- a/pkgs/desktops/gnustep/wrapGNUstepAppsHook.sh
+++ /dev/null
@@ -1,96 +0,0 @@
-if [[ -z "${__nix_wrapGNUstepAppsHook-}" ]]; then
-    __nix_wrapGNUstepAppsHook=1 # Don't run this hook more than once.
-
-    # Inherit arguments given in mkDerivation
-    gnustepWrapperArgs=(${gnustepWrapperArgs-})
-
-    gnustepConfigVars+=(
-        GNUSTEP_MAKEFILES
-        NIX_GNUSTEP_SYSTEM_APPS
-        NIX_GNUSTEP_SYSTEM_ADMIN_APPS
-        NIX_GNUSTEP_SYSTEM_WEB_APPS
-        NIX_GNUSTEP_SYSTEM_TOOLS
-        NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS
-        NIX_GNUSTEP_SYSTEM_LIBRARY
-        NIX_GNUSTEP_SYSTEM_HEADERS
-        NIX_GNUSTEP_SYSTEM_LIBRARIES
-        NIX_GNUSTEP_SYSTEM_DOC
-        NIX_GNUSTEP_SYSTEM_DOC_MAN
-        NIX_GNUSTEP_SYSTEM_DOC_INFO
-    )
-
-    wrapGNUstepApp() {
-        wrapProgram "$1" \
-            --set GNUSTEP_CONFIG_FILE "$out/GNUstep.conf" \
-            "${gnustepWrapperArgs[@]}"
-    }
-
-    ensureGNUstepConfig() (
-        if [[ -f "$out/GNUstep.conf" ]]; then
-            return
-        fi
-
-        echo "writing GNUstep config file"
-
-        gsAddToSearchPath() {
-            if [[ -d "$2" && "${!1-}" != *"$2"* ]]; then
-                addToSearchPath "$1" "$2"
-            fi
-        }
-
-        gsAddToIncludeSearchPath() {
-            local -n ref="$1"
-
-            if [[ -d "$2" && "${ref-}" != *"$2"* ]]; then
-                if [[ "${ref-}" != "" ]]; then
-                    ref+=" "
-                fi
-
-                ref+="$2"
-            fi
-        }
-
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_APPS "$out/lib/GNUstep/Applications"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_APPS "$out/lib/GNUstep/Applications"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_WEB_APPS "$out/lib/GNUstep/WebApplications"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_TOOLS "$out/bin"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_ADMIN_TOOLS "$out/sbin"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARY "$out/lib/GNUstep"
-        gsAddToIncludeSearchPath NIX_GNUSTEP_SYSTEM_HEADERS "$out/include"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_LIBRARIES "$out/lib"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC "$out/share/GNUstep/Documentation"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_MAN "$out/share/man"
-        gsAddToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$out/share/info"
-
-        for var in "${gnustepConfigVars[@]}"; do
-            if [[ -n "${!var-}" ]]; then
-                printf '%s="%s"\n' "$var" "${!var}"
-            fi
-        done > "$out/GNUstep.conf"
-    )
-
-    # Note: $gnustepWrapperArgs still gets defined even if ${dontWrapGNUstepApps-} is set.
-    wrapGNUstepAppsHook() {
-        # skip this hook when requested
-        [[ -z "${dontWrapGNUstepApps-}" ]] || return 0
-
-        # guard against running multiple times (e.g. due to propagation)
-        [[ -z "$wrapGNUstepAppsHookHasRun" ]] || return 0
-        wrapGNUstepAppsHookHasRun=1
-
-        local targetDirs=("$prefix/bin")
-        echo "wrapping GNUstep applications in ${targetDirs[@]}"
-
-        for targetDir in "${targetDirs[@]}"; do
-            [[ -d "$targetDir" ]] || continue
-
-            while IFS= read -r -d '' file; do
-                ensureGNUstepConfig
-                echo "wrapping $file"
-                wrapGNUstepApp "$file"
-            done < <(find "$targetDir" ! -type d -executable -print0)
-        done
-    }
-
-    fixupOutputHooks+=(wrapGNUstepAppsHook)
-fi
diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index a3ceed9c43e0..6ea31a57c9e2 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -3,7 +3,7 @@
 , lib
 , autoPatchelfHook
 , wrapQtAppsHook
-, gnustep
+, gnustep-libobjc
 , libbsd
 , libffi_3_3
 , ncurses6
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gnustep.libobjc
+    gnustep-libobjc
     libbsd
     libffi_3_3
     ncurses6
diff --git a/pkgs/tools/archivers/unar/default.nix b/pkgs/tools/archivers/unar/default.nix
index 445683555dc7..b9b205324ab0 100644
--- a/pkgs/tools/archivers/unar/default.nix
+++ b/pkgs/tools/archivers/unar/default.nix
@@ -2,7 +2,8 @@
 , stdenv
 , fetchFromGitHub
 , installShellFiles
-, gnustep
+, gnustep-base
+, gnustep-make
 , bzip2
 , zlib
 , icu
@@ -54,11 +55,11 @@ stdenv.mkDerivation rec {
     '');
 
   buildInputs = [ bzip2 icu openssl wavpack zlib ] ++
-    lib.optionals stdenv.hostPlatform.isLinux [ gnustep.base ] ++
+    lib.optionals stdenv.hostPlatform.isLinux [ gnustep-base ] ++
     lib.optionals stdenv.hostPlatform.isDarwin [ Foundation AppKit ];
 
   nativeBuildInputs = [ installShellFiles ] ++
-    lib.optionals stdenv.hostPlatform.isLinux [ gnustep.make ] ++
+    lib.optionals stdenv.hostPlatform.isLinux [ gnustep-make ] ++
     lib.optionals stdenv.hostPlatform.isDarwin [ xcbuildHook ];
 
   xcbuildFlags = lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/tools/networking/openvpn/openvpn-auth-ldap.nix b/pkgs/tools/networking/openvpn/openvpn-auth-ldap.nix
index 385281b010ab..8c8f2004b81b 100644
--- a/pkgs/tools/networking/openvpn/openvpn-auth-ldap.nix
+++ b/pkgs/tools/networking/openvpn/openvpn-auth-ldap.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   fetchpatch2,
   autoreconfHook,
-  gnustep,
+  gnustep-make,
+  gnustep-base,
+  gnustep-libobjc,
   re2c,
   openldap,
   openssl,
@@ -40,9 +42,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoreconfHook
-    gnustep.base
-    gnustep.libobjc
-    gnustep.make
+    gnustep-libobjc
+    gnustep-make
+    gnustep-base
     re2c
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 79dc5dd6a318..beaf64a1fd3a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -522,6 +522,7 @@ mapAliases {
   gnuradio3_8 = throw "gnuradio3_8 has been removed because it was too old and incompatible with a not EOL swig"; # Added 2024-11-18
   gnuradio3_8Minimal = throw "gnuradio3_8Minimal has been removed because it was too old and incompatible with a not EOL swig"; # Added 2024-11-18
   gnuradio3_8Packages = throw "gnuradio3_8Minimal has been removed because it was too old and incompatible with a not EOL swig"; # Added 2024-11-18
+  gnustep = throw "The gnustep scope has been replaced with top-level packages: gnustep-back, -base, -gui, -libobjc, -make, -systempreferences; gorm, gworkspace, projectcenter."; # Added 2025-01-25
   gn1924 = throw "gn1924 has been removed because it was broken and no longer used by envoy."; # Added 2024-11-03
   gobby5 = throw "'gobby5' has been renamed to/replaced by 'gobby'"; # Converted to throw 2024-10-17
   gradle_6 = throw "Gradle 6 has been removed, as it is end-of-life (https://endoflife.date/gradle) and has many vulnerabilities that are not resolved until Gradle 7."; # Added 2024-10-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17092f5dee69..94f307ae1464 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16792,9 +16792,6 @@ with pkgs;
 
   gnome-session-ctl = callPackage ../by-name/gn/gnome-session/ctl.nix { };
 
-  # Using 43 to match Mutter used in Pantheon
-  gnustep = recurseIntoAttrs (callPackage ../desktops/gnustep { });
-
   lomiri = recurseIntoAttrs (callPackage ../desktops/lomiri { });
 
   lumina = recurseIntoAttrs (callPackage ../desktops/lumina { });
