From: "Samuel-Martineau" <samuel@smartineau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] latexit: init at version 2.16.5
Date: Fri, 01 Dec 2023 02:32:27 +0000
Message-ID: <271345.patch.376c67164cd1@nixpkgs.nixlore.dev>
In-Reply-To: <271345@nixpkgs.nixlore.dev>
References: <271345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271345/commits/376c67164cd1a01c694b49177b7cc6f667af00dd
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../la/latexit/ignore-code-signing.patch      | 347 ++++++++++++++++++
 pkgs/by-name/la/latexit/package.nix           |  60 +++
 .../la/latexit/remove-auto-updates.patch      | 139 +++++++
 pkgs/by-name/la/latexit/update.sh             |  11 +
 4 files changed, 557 insertions(+)
 create mode 100644 pkgs/by-name/la/latexit/ignore-code-signing.patch
 create mode 100644 pkgs/by-name/la/latexit/package.nix
 create mode 100644 pkgs/by-name/la/latexit/remove-auto-updates.patch
 create mode 100644 pkgs/by-name/la/latexit/update.sh

diff --git a/pkgs/by-name/la/latexit/ignore-code-signing.patch b/pkgs/by-name/la/latexit/ignore-code-signing.patch
new file mode 100644
index 000000000000..53c8e8b46015
--- /dev/null
+++ b/pkgs/by-name/la/latexit/ignore-code-signing.patch
@@ -0,0 +1,347 @@
+diff --git a/LaTeXiT-10_9+.xcodeproj/project.pbxproj b/LaTeXiT-10_9+.xcodeproj/project.pbxproj
+index 14d1654..4750d5f 100644
+--- a/LaTeXiT-10_9+.xcodeproj/project.pbxproj
++++ b/LaTeXiT-10_9+.xcodeproj/project.pbxproj
+@@ -3,7 +3,7 @@
+ 	archiveVersion = 1;
+ 	classes = {
+ 	};
+-	objectVersion = 45;
++	objectVersion = 54;
+ 	objects = {
+ 
+ /* Begin PBXAggregateTarget section */
+@@ -3538,12 +3538,13 @@
+ 				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
+ 				CODE_SIGN_ENTITLEMENTS = "XPC Services/LaTeXiT App extension XPC Service/LaTeXiT App extension XPC Service.entitlements";
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				COMBINE_HIDPI_IMAGES = YES;
+ 				COPY_PHASE_STRIP = NO;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+ 				DEBUG_INFORMATION_FORMAT = dwarf;
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				ENABLE_HARDENED_RUNTIME = YES;
+ 				ENABLE_STRICT_OBJC_MSGSEND = YES;
+ 				ENABLE_TESTABILITY = YES;
+@@ -3567,7 +3568,7 @@
+ 					Services/Common,
+ 				);
+ 				INFOPLIST_FILE = "XPC Services/LaTeXiT App extension XPC Service/Info.plist";
+-				MACOSX_DEPLOYMENT_TARGET = 10.9;
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				MARKETING_VERSION = 2.16.5;
+ 				MTL_ENABLE_DEBUG_INFO = INCLUDE_SOURCE;
+ 				MTL_FAST_MATH = YES;
+@@ -3579,6 +3580,7 @@
+ 				);
+ 				PRODUCT_BUNDLE_IDENTIFIER = fr.chachatelier.pierre.LaTeXiT.appex.xpc;
+ 				PRODUCT_NAME = "$(TARGET_NAME)";
++				PROVISIONING_PROFILE_SPECIFIER = "";
+ 				SDKROOT = macosx;
+ 				SKIP_INSTALL = YES;
+ 			};
+@@ -3619,12 +3621,13 @@
+ 				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
+ 				CODE_SIGN_ENTITLEMENTS = "XPC Services/LaTeXiT App extension XPC Service/LaTeXiT App extension XPC Service.entitlements";
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				COMBINE_HIDPI_IMAGES = YES;
+ 				COPY_PHASE_STRIP = NO;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+ 				DEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				ENABLE_HARDENED_RUNTIME = YES;
+ 				ENABLE_NS_ASSERTIONS = NO;
+ 				ENABLE_STRICT_OBJC_MSGSEND = YES;
+@@ -3642,7 +3645,7 @@
+ 					Services/Common,
+ 				);
+ 				INFOPLIST_FILE = "XPC Services/LaTeXiT App extension XPC Service/Info.plist";
+-				MACOSX_DEPLOYMENT_TARGET = 10.9;
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				MARKETING_VERSION = 2.16.5;
+ 				MTL_ENABLE_DEBUG_INFO = NO;
+ 				MTL_FAST_MATH = YES;
+@@ -3654,6 +3657,7 @@
+ 				);
+ 				PRODUCT_BUNDLE_IDENTIFIER = fr.chachatelier.pierre.LaTeXiT.appex.xpc;
+ 				PRODUCT_NAME = "$(TARGET_NAME)";
++				PROVISIONING_PROFILE_SPECIFIER = "";
+ 				SDKROOT = macosx;
+ 				SKIP_INSTALL = YES;
+ 			};
+@@ -3665,9 +3669,10 @@
+ 				CLANG_ENABLE_OBJC_WEAK = YES;
+ 				CODE_SIGN_ENTITLEMENTS = LaTeXiT.entitlements;
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				ENABLE_HARDENED_RUNTIME = YES;
+ 				FRAMEWORK_SEARCH_PATHS = (
+ 					"\"$(SRCROOT)/Frameworks\"",
+@@ -3715,6 +3720,7 @@
+ 					"\"$(SRCROOT)/Frameworks\"",
+ 					"\"$(SRCROOT)\"",
+ 				);
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				MARKETING_VERSION = 2.16.5;
+ 				OTHER_CFLAGS = "";
+ 				OTHER_LDFLAGS = (
+@@ -3737,10 +3743,11 @@
+ 				CLANG_ENABLE_OBJC_WEAK = YES;
+ 				CODE_SIGN_ENTITLEMENTS = LaTeXiT.entitlements;
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+ 				DEAD_CODE_STRIPPING = YES;
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				ENABLE_HARDENED_RUNTIME = YES;
+ 				FRAMEWORK_SEARCH_PATHS = (
+ 					"\"$(SRCROOT)/Frameworks\"",
+@@ -3786,6 +3793,7 @@
+ 					"\"$(SRCROOT)/Frameworks\"",
+ 					"\"$(SRCROOT)\"",
+ 				);
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				MARKETING_VERSION = 2.16.5;
+ 				OTHER_CFLAGS = "";
+ 				OTHER_LDFLAGS = (
+@@ -3833,7 +3841,7 @@
+ 				GCC_WARN_UNDECLARED_SELECTOR = YES;
+ 				IBC_STRIP_NIBS = NO;
+ 				LD_RUNPATH_SEARCH_PATHS = "@loader_path/../Frameworks";
+-				MACOSX_DEPLOYMENT_TARGET = 10.9;
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				ONLY_ACTIVE_ARCH = YES;
+ 			};
+ 			name = Development;
+@@ -3886,7 +3894,7 @@
+ 				GCC_WARN_UNUSED_VALUE = YES;
+ 				GCC_WARN_UNUSED_VARIABLE = YES;
+ 				LD_RUNPATH_SEARCH_PATHS = "@loader_path/../Frameworks";
+-				MACOSX_DEPLOYMENT_TARGET = 10.9;
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 			};
+ 			name = Deployment;
+ 		};
+@@ -3895,9 +3903,10 @@
+ 			buildSettings = {
+ 				CLANG_ENABLE_OBJC_WEAK = YES;
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				FRAMEWORK_SEARCH_PATHS = (
+ 					Frameworks,
+ 					"\"$(SRCROOT)/Frameworks\"",
+@@ -3950,9 +3959,10 @@
+ 			buildSettings = {
+ 				CLANG_ENABLE_OBJC_WEAK = YES;
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				FRAMEWORK_SEARCH_PATHS = (
+ 					Frameworks,
+ 					"\"$(SRCROOT)/Frameworks\"",
+@@ -4035,12 +4045,13 @@
+ 				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
+ 				CODE_SIGN_ENTITLEMENTS = LaTeXiT_AppExtension/LaTeXiT_AppExtension.entitlements;
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				COMBINE_HIDPI_IMAGES = YES;
+ 				COPY_PHASE_STRIP = NO;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+ 				DEBUG_INFORMATION_FORMAT = dwarf;
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				ENABLE_HARDENED_RUNTIME = YES;
+ 				ENABLE_STRICT_OBJC_MSGSEND = YES;
+ 				ENABLE_TESTABILITY = YES;
+@@ -4064,8 +4075,12 @@
+ 					Services/Common,
+ 				);
+ 				INFOPLIST_FILE = LaTeXiT_AppExtension/Info.plist;
+-				LD_RUNPATH_SEARCH_PATHS = "$(inherited) @executable_path/../Frameworks @executable_path/../../../../Frameworks";
+-				MACOSX_DEPLOYMENT_TARGET = 10.10;
++				LD_RUNPATH_SEARCH_PATHS = (
++					"$(inherited)",
++					"@executable_path/../Frameworks",
++					"@executable_path/../../../../Frameworks",
++				);
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				MARKETING_VERSION = 2.16.5;
+ 				MTL_ENABLE_DEBUG_INFO = INCLUDE_SOURCE;
+ 				MTL_FAST_MATH = YES;
+@@ -4119,12 +4134,13 @@
+ 				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
+ 				CODE_SIGN_ENTITLEMENTS = LaTeXiT_AppExtension/LaTeXiT_AppExtension.entitlements;
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				COMBINE_HIDPI_IMAGES = YES;
+ 				COPY_PHASE_STRIP = NO;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+ 				DEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				ENABLE_HARDENED_RUNTIME = YES;
+ 				ENABLE_NS_ASSERTIONS = NO;
+ 				ENABLE_STRICT_OBJC_MSGSEND = YES;
+@@ -4142,8 +4158,12 @@
+ 					Services/Common,
+ 				);
+ 				INFOPLIST_FILE = LaTeXiT_AppExtension/Info.plist;
+-				LD_RUNPATH_SEARCH_PATHS = "$(inherited) @executable_path/../Frameworks @executable_path/../../../../Frameworks";
+-				MACOSX_DEPLOYMENT_TARGET = 10.10;
++				LD_RUNPATH_SEARCH_PATHS = (
++					"$(inherited)",
++					"@executable_path/../Frameworks",
++					"@executable_path/../../../../Frameworks",
++				);
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				MARKETING_VERSION = 2.16.5;
+ 				MTL_ENABLE_DEBUG_INFO = NO;
+ 				MTL_FAST_MATH = YES;
+@@ -4156,6 +4176,7 @@
+ 				);
+ 				PRODUCT_BUNDLE_IDENTIFIER = fr.chachatelier.pierre.LaTeXiT.appex;
+ 				PRODUCT_NAME = "$(TARGET_NAME)";
++				PROVISIONING_PROFILE_SPECIFIER = "";
+ 				SDKROOT = macosx;
+ 				SKIP_INSTALL = YES;
+ 			};
+@@ -4196,12 +4217,13 @@
+ 				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
+ 				CODE_SIGN_ENTITLEMENTS = "XPC Services/LaTeXiT XPC Service/LaTeXiT XPC Service.entitlements";
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				COMBINE_HIDPI_IMAGES = YES;
+ 				COPY_PHASE_STRIP = NO;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+ 				DEBUG_INFORMATION_FORMAT = dwarf;
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				ENABLE_HARDENED_RUNTIME = YES;
+ 				ENABLE_STRICT_OBJC_MSGSEND = YES;
+ 				ENABLE_TESTABILITY = YES;
+@@ -4225,7 +4247,7 @@
+ 					Services/Common,
+ 				);
+ 				INFOPLIST_FILE = "XPC Services/LaTeXiT XPC Service/Info.plist";
+-				MACOSX_DEPLOYMENT_TARGET = 10.9;
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				MARKETING_VERSION = 2.16.5;
+ 				MTL_ENABLE_DEBUG_INFO = INCLUDE_SOURCE;
+ 				MTL_FAST_MATH = YES;
+@@ -4237,6 +4259,7 @@
+ 				);
+ 				PRODUCT_BUNDLE_IDENTIFIER = fr.chachatelier.pierre.LaTeXiT.xpc;
+ 				PRODUCT_NAME = "$(TARGET_NAME)";
++				PROVISIONING_PROFILE_SPECIFIER = "";
+ 				SDKROOT = macosx;
+ 				SKIP_INSTALL = YES;
+ 			};
+@@ -4277,12 +4300,13 @@
+ 				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
+ 				CODE_SIGN_ENTITLEMENTS = "XPC Services/LaTeXiT XPC Service/LaTeXiT XPC Service.entitlements";
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				COMBINE_HIDPI_IMAGES = YES;
+ 				COPY_PHASE_STRIP = NO;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+ 				DEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				ENABLE_HARDENED_RUNTIME = YES;
+ 				ENABLE_NS_ASSERTIONS = NO;
+ 				ENABLE_STRICT_OBJC_MSGSEND = YES;
+@@ -4300,7 +4324,7 @@
+ 					Services/Common,
+ 				);
+ 				INFOPLIST_FILE = "XPC Services/LaTeXiT XPC Service/Info.plist";
+-				MACOSX_DEPLOYMENT_TARGET = 10.9;
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				MARKETING_VERSION = 2.16.5;
+ 				MTL_ENABLE_DEBUG_INFO = NO;
+ 				MTL_FAST_MATH = YES;
+@@ -4312,6 +4336,7 @@
+ 				);
+ 				PRODUCT_BUNDLE_IDENTIFIER = fr.chachatelier.pierre.LaTeXiT.xpc;
+ 				PRODUCT_NAME = "$(TARGET_NAME)";
++				PROVISIONING_PROFILE_SPECIFIER = "";
+ 				SDKROOT = macosx;
+ 				SKIP_INSTALL = YES;
+ 			};
+@@ -4323,9 +4348,10 @@
+ 				CLANG_ENABLE_OBJC_WEAK = YES;
+ 				CODE_SIGN_ENTITLEMENTS = "LaTeXiT Helper.entitlements";
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				ENABLE_HARDENED_RUNTIME = YES;
+ 				FRAMEWORK_SEARCH_PATHS = (
+ 					"\"$(SRCROOT)/Frameworks\"",
+@@ -4360,7 +4386,7 @@
+ 				GCC_WARN_UNUSED_VARIABLE = YES;
+ 				INFOPLIST_FILE = "Legacy/LaTeXiT Helper/Info.plist";
+ 				INSTALL_PATH = "$(HOME)/Applications";
+-				MACOSX_DEPLOYMENT_TARGET = 10.9;
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				MARKETING_VERSION = 2.16.5;
+ 				OTHER_CFLAGS = "";
+ 				OTHER_LDFLAGS = "";
+@@ -4379,10 +4405,11 @@
+ 				CLANG_ENABLE_OBJC_WEAK = YES;
+ 				CODE_SIGN_ENTITLEMENTS = "LaTeXiT Helper.entitlements";
+ 				CODE_SIGN_IDENTITY = "Apple Development";
+-				CODE_SIGN_STYLE = Automatic;
++				"CODE_SIGN_IDENTITY[sdk=macosx*]" = "-";
++				CODE_SIGN_STYLE = Manual;
+ 				CURRENT_PROJECT_VERSION = 2.16.5;
+ 				DEAD_CODE_STRIPPING = YES;
+-				DEVELOPMENT_TEAM = 7SFX84GNR7;
++				DEVELOPMENT_TEAM = "";
+ 				ENABLE_HARDENED_RUNTIME = YES;
+ 				FRAMEWORK_SEARCH_PATHS = (
+ 					"\"$(SRCROOT)/Frameworks\"",
+@@ -4415,7 +4442,7 @@
+ 				GCC_WARN_UNUSED_VARIABLE = YES;
+ 				INFOPLIST_FILE = "Legacy/LaTeXiT Helper/Info.plist";
+ 				INSTALL_PATH = "$(HOME)/Applications";
+-				MACOSX_DEPLOYMENT_TARGET = 10.9;
++				MACOSX_DEPLOYMENT_TARGET = 10.13;
+ 				MARKETING_VERSION = 2.16.5;
+ 				OTHER_CFLAGS = "";
+ 				OTHER_LDFLAGS = "";
diff --git a/pkgs/by-name/la/latexit/package.nix b/pkgs/by-name/la/latexit/package.nix
new file mode 100644
index 000000000000..666be14b2f98
--- /dev/null
+++ b/pkgs/by-name/la/latexit/package.nix
@@ -0,0 +1,60 @@
+{ stdenv
+, xcodeenv
+, fetchurl
+, unzip
+, makeWrapper
+, lib
+, texlive
+, writeScript
+}: stdenv.mkDerivation rec {
+  pname = "latexit";
+  version = "2.16.5";
+
+  src = fetchurl {
+    url = "https://pierre.chachatelier.fr/latexit/downloads/LaTeXiT-source-${builtins.replaceStrings ["."] ["_"] version}.zip";
+    hash = "sha256-A2c63bf8v60GtaNfSwuylMp4f4caPpA/AerzJKQVo5c=";
+  };
+
+  patches = [ ./ignore-code-signing.patch ./remove-auto-updates.patch ];
+
+  sourceRoot = "./LaTeXiT-mainline";
+
+  nativeBuildInputs =
+    let
+      xcode = xcodeenv.composeXcodeWrapper { version = "15.0"; };
+    in
+    [
+      unzip
+      xcode
+      makeWrapper
+    ];
+
+  buildPhase = ''
+    runHook preBuild
+    export LD=$CXX
+    xcodebuild clean build -project LaTeXiT-10_9+.xcodeproj -scheme LaTeXiT -verbose -configuration Deployment -derivedDataPath DerivedData
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r DerivedData/Build/Products/Deployment/LaTeXiT.app $out/Applications
+    wrapProgram $out/Applications/LaTeXiT.app/Contents/MacOS/LaTeXiT --prefix PATH : ${lib.makeBinPath [ texlive.combined.scheme-full ]}
+    codesign --force --deep -s - $out/Applications/LaTeXiT.app
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "Graphical interface for LaTeX";
+    longDescription = ''Should LaTeXiT be categorized, it would be an equation editor. This is not the plain truth, since LaTeXiT is "simply" a graphical interface above a LaTeX engine. However, its large set of features is a reason to see it as an editor; this is the goal in fact'';
+    homepage = "https://www.chachatelier.fr/latexit/";
+    changelog = "https://pierre.chachatelier.fr/latexit/downloads/latexit-changelog-en.html#version-${version}";
+    license = licenses.cecill20;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ samuel-martineau ];
+  };
+}
+
diff --git a/pkgs/by-name/la/latexit/remove-auto-updates.patch b/pkgs/by-name/la/latexit/remove-auto-updates.patch
new file mode 100644
index 000000000000..ec0c26ac8af8
--- /dev/null
+++ b/pkgs/by-name/la/latexit/remove-auto-updates.patch
@@ -0,0 +1,139 @@
+diff --git a/AppController.h b/AppController.h
+index f067033..d64b07c 100644
+--- a/AppController.h
++++ b/AppController.h
+@@ -41,7 +41,6 @@
+   IBOutlet NSTextView*    updatesInformationTextView;
+   IBOutlet NSWindow*      whiteColorWarningWindow;
+   IBOutlet NSButton*      whiteColorWarningWindowCheckBox;
+-  IBOutlet SUUpdater*     sparkleUpdater;
+ 
+   NSBox*                  openFileTypeView;
+   NSOpenPanel*            openFileTypeOpenPanel;
+@@ -220,9 +219,6 @@
+ //LatexPalette installation
+ -(BOOL) installLatexPalette:(NSURL*)palettePath;
+ 
+-//Sparkle
+--(SUUpdater*) sparkleUpdater;
+-
+ //NSApplicationDelegate
+ -(BOOL) application:(NSApplication*)theApplication openFile:(NSString*)filename;
+ 
+diff --git a/AppController.m b/AppController.m
+index a971acf..28b726a 100644
+--- a/AppController.m
++++ b/AppController.m
+@@ -64,8 +64,6 @@
+ #include <sys/types.h>
+ #include <sys/wait.h>
+ 
+-#import <Sparkle/Sparkle.h>
+-
+ @interface MyTextAttachementCell : NSTextAttachmentCell
+ @end
+ @implementation MyTextAttachementCell
+@@ -390,11 +388,6 @@ static NSMutableDictionary* cachePaths = nil;
+ {
+   //migrate to sparkle
+   NSUserDefaults* userDefaults = [NSUserDefaults standardUserDefaults];
+-  if ([userDefaults objectForKey:Old_CheckForNewVersionsKey])
+-  {
+-    [[self sparkleUpdater] setAutomaticallyChecksForUpdates:[userDefaults boolForKey:Old_CheckForNewVersionsKey]];
+-    [userDefaults removeObjectForKey:Old_CheckForNewVersionsKey];
+-  }
+   //resolve some bindings
+   [self->whiteColorWarningWindowCheckBox bind:NSValueBinding
+     toObject:[NSUserDefaultsController sharedUserDefaultsController]
+@@ -456,12 +449,6 @@ static NSMutableDictionary* cachePaths = nil;
+ }
+ //end currentDocument
+ 
+--(SUUpdater*) sparkleUpdater
+-{
+-  return self->sparkleUpdater;
+-}
+-//end sparkleUpdater
+-
+ -(NSWindow*) whiteColorWarningWindow
+ {
+   return self->whiteColorWarningWindow;
+@@ -828,9 +815,6 @@ static NSMutableDictionary* cachePaths = nil;
+     self->shouldOpenInstallLaTeXHelp = NO;
+     [self showHelp:self section:[NSString stringWithFormat:@"\n%@\n", NSLocalizedString(@"Install LaTeX", @"")]];
+   }//end if (self->shouldOpenInstallLaTeXHelp)
+-
+-  if ([self->sparkleUpdater automaticallyChecksForUpdates])
+-    [self->sparkleUpdater checkForUpdatesInBackground];
+ }
+ //end applicationDidFinishLaunching:
+ 
+@@ -1960,17 +1944,6 @@ static NSMutableDictionary* cachePaths = nil;
+ }
+ //end openWebSite:
+ 
+-//check for updates on LaTeXiT's web site
+-//if <sender> is nil, it's considered as a background task and will only present a panel if a new version is available.
+--(IBAction) checkUpdates:(id)sender
+-{
+-  if (!sender)
+-    [self->sparkleUpdater checkForUpdatesInBackground];
+-  else
+-    [self->sparkleUpdater checkForUpdates:sender];
+-}
+-//end checkUpdates:
+-
+ -(IBAction) showHelp:(id)sender
+ {
+   BOOL ok = YES;
+diff --git a/PreferencesWindowController.h b/PreferencesWindowController.h
+index 22e1884..591ed92 100644
+--- a/PreferencesWindowController.h
++++ b/PreferencesWindowController.h
+@@ -219,9 +219,6 @@ extern NSString* PluginsToolbarItemIdentifier;
+   IBOutlet NSButton*                encapsulationsAddButton;
+   IBOutlet NSButton*                encapsulationsRemoveButton;
+   IBOutlet NSButton*                libraryVacuumButton;
+-
+-  IBOutlet NSButton* updatesCheckUpdatesButton;
+-  IBOutlet NSButton* updatesCheckUpdatesNowButton;
+   
+   IBOutlet NSTableView* pluginsPluginTableView;
+   IBOutlet NSBox*       pluginsConfigurationBox;
+diff --git a/PreferencesWindowController.m b/PreferencesWindowController.m
+index 3bbea76..a0e1894 100644
+--- a/PreferencesWindowController.m
++++ b/PreferencesWindowController.m
+@@ -61,8 +61,6 @@
+ #import "TextViewWithPlaceHolder.h"
+ #import "Utils.h"
+ 
+-#import <Sparkle/Sparkle.h>
+-
+ #define NSAppKitVersionNumber10_4 824
+ 
+ NSString* GeneralToolbarItemIdentifier     = @"GeneralToolbarItemIdentifier";
+@@ -1162,13 +1160,6 @@ NSString* PluginsToolbarItemIdentifier     = @"PluginsToolbarItemIdentifier";
+   [self->libraryVacuumButton sizeToFit];
+   [self->libraryVacuumButton setTarget:self];
+   [self->libraryVacuumButton setAction:@selector(libraryVacuum:)];
+-
+-  //updates
+-  [self->updatesCheckUpdatesButton bind:NSValueBinding toObject:[[AppController appController] sparkleUpdater]
+-    withKeyPath:@"automaticallyChecksForUpdates"
+-    options:[NSDictionary dictionaryWithObjectsAndKeys:
+-      [BoolTransformer transformerWithFalseValue:@(NSOffState) trueValue:@(NSOnState)],
+-      NSValueTransformerBindingOption, nil]];
+       
+   //plugins
+   /* disabled for now */
+@@ -1372,9 +1363,6 @@ NSString* PluginsToolbarItemIdentifier     = @"PluginsToolbarItemIdentifier";
+   NSFontManager* fontManager = [NSFontManager sharedFontManager];
+   if ([fontManager delegate] == self)
+     [fontManager setDelegate:nil];
+-    
+-  //update from SUUpdater
+-  [self->updatesCheckUpdatesNowButton setEnabled:![[[AppController appController] sparkleUpdater] updateInProgress]];
+ }
+ //end toolbarHit:
+ 
diff --git a/pkgs/by-name/la/latexit/update.sh b/pkgs/by-name/la/latexit/update.sh
new file mode 100644
index 000000000000..8cd7f4066948
--- /dev/null
+++ b/pkgs/by-name/la/latexit/update.sh
@@ -0,0 +1,11 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused common-updater-scripts
+# shellcheck shell=bash
+
+version="$(
+    curl -s "https://pierre.chachatelier.fr/latexit/downloads/latexit-sparkle-en.rss" | # Fetch the release RSS feed
+        sed -nr 's/<title>Version (.*)<\/title>/\1/p' |                                 # Extract the version numbers
+        tail -1 |                                                                       # Select the last one
+        xargs                                                                           # Trim the extra spaces
+)"
+update-source-version latexit "$version"
