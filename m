From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] kdePackages: metadata update
Date: Thu, 15 May 2025 17:00:18 +0000
Message-ID: <407400.patch.b5994b17024c@nixpkgs.nixlore.dev>
In-Reply-To: <407400@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400/commits/b5994b17024c4cf1a86b57b16f1713a2a80b0b54
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/dragon/default.nix     |   16 +-
 pkgs/kde/gear/gwenview/default.nix   |    3 +
 pkgs/kde/gear/juk/default.nix        |    3 +
 pkgs/kde/gear/neochat/default.nix    |    2 -
 pkgs/kde/generated/dependencies.json |   91 +-
 pkgs/kde/generated/licenses.json     |   46 +-
 pkgs/kde/generated/projects.json     | 1650 +++++++++++++-------------
 pkgs/kde/lib/mk-kde-derivation.nix   |    1 +
 8 files changed, 964 insertions(+), 848 deletions(-)

diff --git a/pkgs/kde/gear/dragon/default.nix b/pkgs/kde/gear/dragon/default.nix
index a825f60421b9..db28172a7dfe 100644
--- a/pkgs/kde/gear/dragon/default.nix
+++ b/pkgs/kde/gear/dragon/default.nix
@@ -1,5 +1,19 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  kconfigwidgets,
+  kparts,
+  kxmlgui,
+  phonon,
+}:
 mkKdeDerivation {
   pname = "dragon";
+
+  extraBuildInputs = [
+    kconfigwidgets
+    kparts
+    kxmlgui
+    phonon
+  ];
+
   meta.mainProgram = "dragon";
 }
diff --git a/pkgs/kde/gear/gwenview/default.nix b/pkgs/kde/gear/gwenview/default.nix
index f0b7542fb8ea..f237c341ea45 100644
--- a/pkgs/kde/gear/gwenview/default.nix
+++ b/pkgs/kde/gear/gwenview/default.nix
@@ -3,6 +3,7 @@
   qtsvg,
   qtwayland,
   qtimageformats,
+  phonon,
   pkg-config,
   cfitsio,
   exiv2,
@@ -25,6 +26,8 @@ mkKdeDerivation {
     # adds support for webp and other image formats
     qtimageformats
 
+    phonon
+
     cfitsio
     exiv2
     baloo
diff --git a/pkgs/kde/gear/juk/default.nix b/pkgs/kde/gear/juk/default.nix
index c0bc805639a4..4ef36a9a6b14 100644
--- a/pkgs/kde/gear/juk/default.nix
+++ b/pkgs/kde/gear/juk/default.nix
@@ -1,6 +1,7 @@
 {
   mkKdeDerivation,
   qtsvg,
+  phonon,
   taglib,
 }:
 mkKdeDerivation {
@@ -8,7 +9,9 @@ mkKdeDerivation {
 
   extraBuildInputs = [
     qtsvg
+    phonon
     taglib
   ];
+
   meta.mainProgram = "juk";
 }
diff --git a/pkgs/kde/gear/neochat/default.nix b/pkgs/kde/gear/neochat/default.nix
index 56c96f2245ff..ed064857e5f9 100644
--- a/pkgs/kde/gear/neochat/default.nix
+++ b/pkgs/kde/gear/neochat/default.nix
@@ -2,7 +2,6 @@
   mkKdeDerivation,
   qtlocation,
   qtwebview,
-  kunifiedpush,
 }:
 mkKdeDerivation {
   pname = "neochat";
@@ -10,7 +9,6 @@ mkKdeDerivation {
   extraBuildInputs = [
     qtlocation
     qtwebview
-    kunifiedpush
   ];
   meta.mainProgram = "neochat";
 }
diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index cadebb1f0d8c..a2a8f6c02a6d 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -49,6 +49,7 @@
       "extra-cmake-modules",
       "grantleetheme",
       "kcodecs",
+      "kcolorscheme",
       "kcontacts",
       "kmime",
       "ktextaddons",
@@ -251,8 +252,20 @@
       "kcrash",
       "ki18n",
       "kirigami",
+      "kitemmodels",
       "knewstuff"
     ],
+    "atcore": [
+      "extra-cmake-modules"
+    ],
+    "atelier": [
+      "atcore",
+      "extra-cmake-modules",
+      "kconfig",
+      "ki18n",
+      "ktexteditor",
+      "kxmlgui"
+    ],
     "atlantik": [
       "extra-cmake-modules",
       "kconfig",
@@ -568,6 +581,19 @@
       "ktextwidgets",
       "kwidgetsaddons"
     ],
+    "chessament": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "ki18n",
+      "kiconthemes",
+      "kirigami",
+      "kirigami-addons",
+      "kitemmodels",
+      "qcoro",
+      "qqc2-desktop-style",
+      "qtkeychain"
+    ],
     "codevis": [
       "extra-cmake-modules",
       "kcmutils",
@@ -661,6 +687,7 @@
       "kbookmarks",
       "kcmutils",
       "kcodecs",
+      "kcolorscheme",
       "kcompletion",
       "kconfig",
       "kcoreaddons",
@@ -699,20 +726,12 @@
     "dragon": [
       "extra-cmake-modules",
       "kconfig",
-      "kconfigwidgets",
       "kcoreaddons",
       "kcrash",
-      "kdbusaddons",
       "kdoctools",
       "ki18n",
       "kio",
-      "kjobwidgets",
-      "kparts",
-      "kwidgetsaddons",
-      "kwindowsystem",
-      "kxmlgui",
-      "phonon",
-      "solid"
+      "kirigami"
     ],
     "drkonqi": [
       "extra-cmake-modules",
@@ -777,6 +796,7 @@
       "extra-cmake-modules",
       "kcalendarcore",
       "kcalutils",
+      "kcolorscheme",
       "kdiagram",
       "kmime",
       "libkdepim"
@@ -926,7 +946,6 @@
       "kwindowsystem",
       "kxmlgui",
       "libkdcraw",
-      "phonon",
       "plasma-activities",
       "purpose",
       "wayland",
@@ -1055,8 +1074,7 @@
       "kwallet",
       "kwidgetsaddons",
       "kwindowsystem",
-      "kxmlgui",
-      "phonon"
+      "kxmlgui"
     ],
     "k3b": [
       "extra-cmake-modules",
@@ -1112,7 +1130,6 @@
       "kio",
       "kservice",
       "kwidgetsaddons",
-      "kwindowsystem",
       "kxmlgui"
     ],
     "kaddressbook": [
@@ -1121,6 +1138,7 @@
       "akonadi-search",
       "extra-cmake-modules",
       "grantleetheme",
+      "kcolorscheme",
       "kiconthemes",
       "kontactinterface",
       "kuserfeedback",
@@ -2262,6 +2280,7 @@
     ],
     "kgeotag": [
       "extra-cmake-modules",
+      "kcolorscheme",
       "kconfigwidgets",
       "kcoreaddons",
       "kcrash",
@@ -2476,6 +2495,7 @@
     ],
     "kile": [
       "extra-cmake-modules",
+      "kcolorscheme",
       "kconfig",
       "kcoreaddons",
       "kcrash",
@@ -2716,6 +2736,7 @@
     ],
     "kitinerary-workbench": [
       "extra-cmake-modules",
+      "kcolorscheme",
       "kio",
       "kitinerary",
       "ktexteditor"
@@ -2730,7 +2751,9 @@
       "extra-cmake-modules",
       "kcoreaddons",
       "kcrash",
-      "ki18n"
+      "ki18n",
+      "kirigami",
+      "kirigami-addons"
     ],
     "kjumpingcube": [
       "extra-cmake-modules",
@@ -3251,6 +3274,7 @@
       "kiconthemes",
       "kio",
       "kparts",
+      "ktexteditor",
       "kwindowsystem",
       "plasma-activities"
     ],
@@ -3447,6 +3471,7 @@
     ],
     "kphotoalbum": [
       "karchive",
+      "kcolorscheme",
       "kcompletion",
       "kconfig",
       "kcoreaddons",
@@ -3524,6 +3549,8 @@
     "kpublictransport": [
       "extra-cmake-modules",
       "ki18n",
+      "kirigami-addons",
+      "kitemmodels",
       "networkmanager-qt"
     ],
     "kqtquickcharts": [
@@ -3675,6 +3702,7 @@
       "karchive",
       "kbookmarks",
       "kcodecs",
+      "kcolorscheme",
       "kcompletion",
       "kconfig",
       "kcoreaddons",
@@ -3915,6 +3943,7 @@
       "kiconthemes",
       "knotifications",
       "knotifyconfig",
+      "kstatusnotifieritem",
       "ktextwidgets",
       "kxmlgui"
     ],
@@ -3940,6 +3969,7 @@
       "extra-cmake-modules",
       "karchive",
       "kauth",
+      "kcolorscheme",
       "kconfig",
       "kguiaddons",
       "ki18n",
@@ -3955,7 +3985,6 @@
     ],
     "ktextwidgets": [
       "extra-cmake-modules",
-      "kcolorscheme",
       "kcompletion",
       "kconfig",
       "ki18n",
@@ -4105,7 +4134,8 @@
       "kcmutils",
       "kcoreaddons",
       "ki18n",
-      "kservice"
+      "kservice",
+      "solid"
     ],
     "kunitconversion": [
       "extra-cmake-modules",
@@ -4214,10 +4244,12 @@
       "extra-cmake-modules"
     ],
     "kwin": [
+      "aurorae",
       "breeze",
       "breeze-icons",
       "extra-cmake-modules",
       "kcmutils",
+      "kcolorscheme",
       "kconfig",
       "kconfigwidgets",
       "kcoreaddons",
@@ -4249,6 +4281,7 @@
       "wayland-protocols"
     ],
     "kwin-x11": [
+      "aurorae",
       "breeze",
       "breeze-icons",
       "extra-cmake-modules",
@@ -4268,7 +4301,6 @@
       "knewstuff",
       "knotifications",
       "kpackage",
-      "kpipewire",
       "kscreenlocker",
       "kservice",
       "ksvg",
@@ -4555,6 +4587,7 @@
     ],
     "lokalize": [
       "extra-cmake-modules",
+      "kcolorscheme",
       "kconfig",
       "kcoreaddons",
       "kcrash",
@@ -4586,6 +4619,7 @@
       "extra-cmake-modules",
       "karchive",
       "kcodecs",
+      "kcolorscheme",
       "kmailtransport",
       "kmime",
       "libkdepim",
@@ -4710,6 +4744,9 @@
       "mauikit",
       "syntax-highlighting"
     ],
+    "mauiman": [
+      "extra-cmake-modules"
+    ],
     "mbox-importer": [
       "akonadi",
       "extra-cmake-modules",
@@ -4806,6 +4843,7 @@
       "kquickcharts",
       "kquickimageeditor",
       "kstatusnotifieritem",
+      "kunifiedpush",
       "kwindowsystem",
       "libquotient",
       "prison",
@@ -5027,6 +5065,7 @@
       "extra-cmake-modules",
       "kcalendarcore",
       "kcmutils",
+      "kcolorscheme",
       "kconfig",
       "kcontacts",
       "kcrash",
@@ -5137,7 +5176,6 @@
       "baloo",
       "breeze",
       "extra-cmake-modules",
-      "kaccounts-integration",
       "kactivitymanagerd",
       "kauth",
       "kcmutils",
@@ -5380,6 +5418,7 @@
       "kcompletion",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "ki18n",
       "kiconthemes",
@@ -5493,6 +5532,7 @@
       "kbookmarks",
       "kcmutils",
       "kcodecs",
+      "kcolorscheme",
       "kcompletion",
       "kconfig",
       "kconfigwidgets",
@@ -5501,7 +5541,6 @@
       "kdbusaddons",
       "kdeclarative",
       "kded",
-      "kdesu",
       "kfilemetadata",
       "kglobalaccel",
       "kglobalacceld",
@@ -5607,6 +5646,7 @@
       "kcrash",
       "kdbusaddons",
       "ki18n",
+      "knotifications",
       "kwindowsystem",
       "polkit-qt-1"
     ],
@@ -5711,8 +5751,7 @@
       "kcoreaddons",
       "kguiaddons",
       "kiconthemes",
-      "kirigami",
-      "kquickcharts"
+      "kirigami"
     ],
     "qqc2-desktop-style": [
       "extra-cmake-modules",
@@ -5798,6 +5837,7 @@
     ],
     "rsibreak": [
       "extra-cmake-modules",
+      "kcolorscheme",
       "kconfig",
       "kconfigwidgets",
       "kcoreaddons",
@@ -6097,6 +6137,7 @@
     "systemsettings": [
       "extra-cmake-modules",
       "kcmutils",
+      "kcolorscheme",
       "kconfig",
       "kcrash",
       "kdbusaddons",
@@ -6119,6 +6160,7 @@
     ],
     "tellico": [
       "extra-cmake-modules",
+      "kcolorscheme",
       "kconfig",
       "kconfigwidgets",
       "kcrash",
@@ -6127,6 +6169,7 @@
       "ki18n",
       "kiconthemes",
       "kio",
+      "kio-extras",
       "kitemmodels",
       "knewstuff",
       "kwidgetsaddons",
@@ -6193,9 +6236,6 @@
       "kconfig",
       "kcoreaddons",
       "kcrash",
-      "kdev-php",
-      "kdevelop",
-      "kdevelop-pg-qt",
       "kdoctools",
       "ki18n",
       "kiconthemes",
@@ -6305,6 +6345,7 @@
     "yakuake": [
       "extra-cmake-modules",
       "karchive",
+      "kcolorscheme",
       "kconfig",
       "kcoreaddons",
       "kcrash",
@@ -6334,5 +6375,5 @@
       "kwindowsystem"
     ]
   },
-  "version": "f0a9ee94"
+  "version": "53cdc203"
 }
\ No newline at end of file
diff --git a/pkgs/kde/generated/licenses.json b/pkgs/kde/generated/licenses.json
index ac93447a1295..9a19e2020a8f 100644
--- a/pkgs/kde/generated/licenses.json
+++ b/pkgs/kde/generated/licenses.json
@@ -186,6 +186,11 @@
     "LGPL-2.1-or-later",
     "LicenseRef-KDE-Accepted-GPL"
   ],
+  "aurorae": [
+    "CC0-1.0",
+    "GPL-2.0-or-later",
+    "MIT"
+  ],
   "baloo": [
     "BSD-3-Clause",
     "CC0-1.0",
@@ -385,6 +390,7 @@
     "GPL-2.0-only",
     "GPL-2.0-or-later",
     "GPL-3.0-only",
+    "LGPL-2.0-only",
     "LGPL-2.1-only",
     "LGPL-3.0-only",
     "LGPL-3.0-or-later",
@@ -759,6 +765,7 @@
   ],
   "kcolorscheme": [
     "BSD-2-Clause",
+    "CC-BY-SA-4.0",
     "CC0-1.0",
     "LGPL-2.0-or-later",
     "LGPL-2.1-only",
@@ -1203,7 +1210,10 @@
     "Bison-exception-2.2",
     "CC0-1.0",
     "GPL-3.0-or-later",
-    "LGPL-2.0-or-later"
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-LGPL"
   ],
   "ki18n": [
     "BSD-3-Clause",
@@ -1402,9 +1412,13 @@
     "ODbL-1.0"
   ],
   "kjobwidgets": [
+    "BSD-2-Clause",
     "CC0-1.0",
     "LGPL-2.0-only",
-    "LGPL-2.0-or-later"
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-LGPL"
   ],
   "kjournald": [
     "BSD-3-Clause",
@@ -1840,6 +1854,7 @@
   ],
   "krunner": [
     "BSD-2-Clause",
+    "CC-BY-SA-4.0",
     "CC0-1.0",
     "LGPL-2.0-or-later",
     "LGPL-2.1-only",
@@ -2044,10 +2059,12 @@
   "kwallet": [
     "BSD-3-Clause",
     "CC0-1.0",
+    "GPL-3.0-only",
     "LGPL-2.0-only",
     "LGPL-2.0-or-later",
     "LGPL-2.1-or-later",
-    "LGPL-3.0-or-later"
+    "LGPL-3.0-or-later",
+    "LicenseRef-KDE-Accepted-GPL"
   ],
   "kwallet-pam": [
     "BSD-3-Clause",
@@ -2124,6 +2141,22 @@
     "LicenseRef-KDE-Accepted-LGPL",
     "MIT"
   ],
+  "kwin-x11": [
+    "BSD-2-Clause",
+    "BSD-3-Clause",
+    "CC0-1.0",
+    "GPL-2.0-only",
+    "GPL-2.0-or-later",
+    "GPL-3.0-only",
+    "LGPL-2.0-only",
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-2.1-or-later",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-GPL",
+    "LicenseRef-KDE-Accepted-LGPL",
+    "MIT"
+  ],
   "kwindowsystem": [
     "CC0-1.0",
     "LGPL-2.0-or-later",
@@ -2260,7 +2293,6 @@
     "BSD-3-Clause",
     "CC0-1.0",
     "GPL-2.0-only",
-    "GPL-2.0-or-later",
     "GPL-3.0-only",
     "LGPL-2.0-or-later",
     "LGPL-2.1-only",
@@ -2628,7 +2660,6 @@
   ],
   "plasma-mobile": [
     "Apache-2.0",
-    "BSD-3-Clause",
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-2.0-or-later",
@@ -2645,10 +2676,10 @@
   "plasma-nano": [
     "CC0-1.0",
     "GPL-2.0-or-later",
-    "LGPL-2.0-or-later",
-    "MIT"
+    "LGPL-2.0-or-later"
   ],
   "plasma-nm": [
+    "BSD-2-Clauses",
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-2.0-or-later",
@@ -2702,6 +2733,7 @@
     "LicenseRef-KDE-Accepted-GPL"
   ],
   "plasma-vault": [
+    "BSD-3-Clause",
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-3.0-only",
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index 9192503d8952..85743e9111dc 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -8,7 +8,7 @@
   "abakus": {
     "description": "Simple, keyboard-driven calculator",
     "name": "abakus",
-    "project_path": "playground/utils/abakus",
+    "project_path": "utils/abakus",
     "repo_path": "utilities/abakus"
   },
   "about-distro": {
@@ -20,7 +20,7 @@
   "accessibility-inspector": {
     "description": "Inspect your application accessibility tree",
     "name": "accessibility-inspector",
-    "project_path": "extragear/accessibility/accessibility-inspector",
+    "project_path": "accessibility/accessibility-inspector",
     "repo_path": "accessibility/accessibility-inspector"
   },
   "accounts-qt": {
@@ -56,37 +56,37 @@
   "akonadi": {
     "description": "Cross-desktop storage service for PIM data providing concurrent access",
     "name": "akonadi",
-    "project_path": "kde/pim/akonadi",
+    "project_path": "pim/akonadi",
     "repo_path": "pim/akonadi"
   },
   "akonadi-airsync": {
     "description": "Akonadi Resource to download emails from MS Exchange servers",
     "name": "akonadi-airsync",
-    "project_path": "playground/pim/akonadi-airsync",
+    "project_path": "pim/akonadi-airsync",
     "repo_path": "pim/akonadi-airsync"
   },
   "akonadi-calendar": {
     "description": "Akonadi calendar integration",
     "name": "akonadi-calendar",
-    "project_path": "kde/pim/akonadi-calendar",
+    "project_path": "pim/akonadi-calendar",
     "repo_path": "pim/akonadi-calendar"
   },
   "akonadi-calendar-tools": {
     "description": "Console applications and utilities for managing calendars in Akonadi",
     "name": "akonadi-calendar-tools",
-    "project_path": "kde/pim/akonadi-calendar-tools",
+    "project_path": "pim/akonadi-calendar-tools",
     "repo_path": "pim/akonadi-calendar-tools"
   },
   "akonadi-contacts": {
     "description": "Libraries and daemons to implement Contact Management in Akonadi",
     "name": "akonadi-contacts",
-    "project_path": "kde/pim/akonadi-contacts",
+    "project_path": "pim/akonadi-contacts",
     "repo_path": "pim/akonadi-contacts"
   },
   "akonadi-exchange": {
     "description": "Akonadi plugin for Exchange groupware functionality",
     "name": "akonadi-exchange",
-    "project_path": "playground/pim/akonadi-exchange",
+    "project_path": "pim/akonadi-exchange",
     "repo_path": "pim/akonadi-exchange"
   },
   "akonadi-facebook": {
@@ -116,31 +116,31 @@
   "akonadi-import-wizard": {
     "description": "Assistant to import external PIM data into Akonadi for use in KDE PIM apps",
     "name": "akonadi-import-wizard",
-    "project_path": "kde/pim/akonadi-import-wizard",
+    "project_path": "pim/akonadi-import-wizard",
     "repo_path": "pim/akonadi-import-wizard"
   },
   "akonadi-mime": {
     "description": "Helpers to make working with emails through Akonadi easier",
     "name": "akonadi-mime",
-    "project_path": "kde/pim/akonadi-mime",
+    "project_path": "pim/akonadi-mime",
     "repo_path": "pim/akonadi-mime"
   },
   "akonadi-notes": {
     "description": "Libraries and daemons to implement note management in Akonadi",
     "name": "akonadi-notes",
-    "project_path": "kde/pim/akonadi-notes",
+    "project_path": "pim/akonadi-notes",
     "repo_path": "pim/akonadi-notes"
   },
   "akonadi-phabricator-resource": {
     "description": "Synchronize your Phabricator tasks with KOrganizer",
     "name": "akonadi-phabricator-resource",
-    "project_path": "playground/pim/akonadi-phabricator-resource",
+    "project_path": "pim/akonadi-phabricator-resource",
     "repo_path": "pim/akonadi-phabricator-resource"
   },
   "akonadi-search": {
     "description": "Libraries and daemons to implement searching in Akonadi",
     "name": "akonadi-search",
-    "project_path": "kde/pim/akonadi-search",
+    "project_path": "pim/akonadi-search",
     "repo_path": "pim/akonadi-search"
   },
   "akonadi-sugarcrm": {
@@ -158,19 +158,19 @@
   "akonadiclient": {
     "description": "Command-line interface to Akonadi",
     "name": "akonadiclient",
-    "project_path": "playground/pim/akonadiclient",
+    "project_path": "pim/akonadiclient",
     "repo_path": "pim/akonadiclient"
   },
   "akonadiconsole": {
     "description": "Application for debugging Akonadi Resources",
     "name": "akonadiconsole",
-    "project_path": "kde/pim/akonadiconsole",
+    "project_path": "pim/akonadiconsole",
     "repo_path": "pim/akonadiconsole"
   },
   "akregator": {
     "description": "RSS Feed Reader",
     "name": "akregator",
-    "project_path": "kde/pim/akregator",
+    "project_path": "pim/akregator",
     "repo_path": "pim/akregator"
   },
   "akunambol": {
@@ -182,43 +182,43 @@
   "alkimia": {
     "description": "Library used by KDE finance applications",
     "name": "alkimia",
-    "project_path": "extragear/office/alkimia",
+    "project_path": "office/alkimia",
     "repo_path": "office/alkimia"
   },
   "alligator": {
     "description": "Kirigami-based RSS reader",
     "name": "alligator",
-    "project_path": "extragear/network/alligator",
+    "project_path": "network/alligator",
     "repo_path": "network/alligator"
   },
   "alpaka": {
     "description": "Kirigami client for Ollama",
     "name": "alpaka",
-    "project_path": "playground/utils/alpaka",
+    "project_path": "utils/alpaka",
     "repo_path": "utilities/alpaka"
   },
   "amarok": {
     "description": "Powerful music player that lets you rediscover your music",
     "name": "amarok",
-    "project_path": "extragear/multimedia/amarok",
+    "project_path": "multimedia/amarok",
     "repo_path": "multimedia/amarok"
   },
   "amarok-history": {
     "description": "Amarok history",
     "name": "amarok-history",
-    "project_path": "extragear/multimedia/amarok/amarok-history",
+    "project_path": "multimedia/amarok/amarok-history",
     "repo_path": "historical/amarok-history"
   },
   "amor": {
     "description": "Amusing Misuse of Resources animation that sits on top of the curent window.",
     "name": "amor",
-    "project_path": "playground/games/amor",
+    "project_path": "games/amor",
     "repo_path": "games/amor"
   },
   "analitza": {
     "description": "Library that lets you add mathematical features to your program",
     "name": "analitza",
-    "project_path": "kde/kdeedu/analitza",
+    "project_path": "kdeedu/analitza",
     "repo_path": "education/analitza"
   },
   "android-builder": {
@@ -266,19 +266,19 @@
   "angelfish": {
     "description": "Web browser for Plasma Mobile",
     "name": "angelfish",
-    "project_path": "extragear/base/angelfish",
+    "project_path": "base/angelfish",
     "repo_path": "network/angelfish"
   },
   "apper": {
     "description": "Package management application using PackageKit",
     "name": "apper",
-    "project_path": "extragear/sysadmin/apper",
+    "project_path": "sysadmin/apper",
     "repo_path": "system/apper"
   },
   "appimage-packaging": {
     "description": "Recipes and other materials needed to create application AppImages",
     "name": "appimage-packaging",
-    "project_path": "playground/packaging/appimage-packaging",
+    "project_path": "packaging/appimage-packaging",
     "repo_path": "packaging/appimage-packaging"
   },
   "appmenu-runner": {
@@ -302,37 +302,37 @@
   "arca": {
     "description": "Maui Archiver for compressed files",
     "name": "arca",
-    "project_path": "playground/base/arca",
+    "project_path": "base/arca",
     "repo_path": "maui/arca"
   },
   "arianna": {
     "description": "EPub Reader for mobile devices",
     "name": "arianna",
-    "project_path": "extragear/graphics/arianna",
+    "project_path": "graphics/arianna",
     "repo_path": "graphics/arianna"
   },
   "ark": {
     "description": "File archiver by KDE",
     "name": "ark",
-    "project_path": "kde/kdeutils/ark",
+    "project_path": "kdeutils/ark",
     "repo_path": "utilities/ark"
   },
   "arkade": {
     "description": "Collection of Arcade games developed in Kirigami",
     "name": "arkade",
-    "project_path": "playground/games/arkade",
+    "project_path": "games/arkade",
     "repo_path": "games/arkade"
   },
   "artikulate": {
     "description": "Pronunciation trainer to improve your skills by listening to native speakers",
     "name": "artikulate",
-    "project_path": "kde/kdeedu/artikulate",
+    "project_path": "kdeedu/artikulate",
     "repo_path": "education/artikulate"
   },
   "artikulate-data": {
     "description": "Artikulate course data files",
     "name": "artikulate-data",
-    "project_path": "playground/edu/artikulate-data",
+    "project_path": "edu/artikulate-data",
     "repo_path": "education/artikulate-data"
   },
   "assemblygen": {
@@ -344,31 +344,31 @@
   "asynqt": {
     "description": "Framework which provides convenience methods that make QFuture actually useful",
     "name": "asynqt",
-    "project_path": "playground/libs/asynqt",
+    "project_path": "libs/asynqt",
     "repo_path": "libraries/asynqt"
   },
   "atcore": {
     "description": "Library for connection and management of 3D printers (Atelier Core)",
     "name": "atcore",
-    "project_path": "extragear/base/atcore",
+    "project_path": "base/atcore",
     "repo_path": "libraries/atcore"
   },
   "atcore-cli": {
     "description": "Open Source 3D Printing Host - CLI Interface",
     "name": "atcore-cli",
-    "project_path": "playground/base/atcore-cli",
+    "project_path": "base/atcore-cli",
     "repo_path": "utilities/atcore-cli"
   },
   "atelier": {
     "description": "Desktop interface to control 3D printers powered by AtCore",
     "name": "atelier",
-    "project_path": "playground/base/atelier",
+    "project_path": "base/atelier",
     "repo_path": "utilities/atelier"
   },
   "atlantik": {
     "description": "Atlantik Game",
     "name": "atlantik",
-    "project_path": "playground/games/atlantik",
+    "project_path": "games/atlantik",
     "repo_path": "games/atlantik"
   },
   "attica": {
@@ -380,31 +380,31 @@
   "audex": {
     "description": "Tool for ripping compact discs",
     "name": "audex",
-    "project_path": "playground/multimedia/audex",
+    "project_path": "multimedia/audex",
     "repo_path": "multimedia/audex"
   },
   "audiocd-kio": {
     "description": "KIO worker for accessing audio CDs",
     "name": "audiocd-kio",
-    "project_path": "kde/kdemultimedia/audiocd-kio",
+    "project_path": "kdemultimedia/audiocd-kio",
     "repo_path": "multimedia/audiocd-kio"
   },
   "audiotube": {
     "description": "Client for YouTube Music",
     "name": "audiotube",
-    "project_path": "extragear/multimedia/audiotube",
+    "project_path": "multimedia/audiotube",
     "repo_path": "multimedia/audiotube"
   },
   "aura-browser": {
     "description": "Browser for a fully immersed Big Screen experience allowing you to navigate the world wide web using just your remote control",
     "name": "aura-browser",
-    "project_path": "kde/workspace/aura-browser",
+    "project_path": "workspace/aura-browser",
     "repo_path": "plasma/aura-browser"
   },
   "aurorae": {
     "description": "Aurorae is a themeable window decoration for KWin",
     "name": "aurorae",
-    "project_path": "playground/base/aurorae",
+    "project_path": "base/aurorae",
     "repo_path": "plasma/aurorae"
   },
   "automoc": {
@@ -428,55 +428,55 @@
   "baloo-widgets": {
     "description": "Widgets for Baloo",
     "name": "baloo-widgets",
-    "project_path": "kde/applications/baloo-widgets",
+    "project_path": "applications/baloo-widgets",
     "repo_path": "libraries/baloo-widgets"
   },
   "bangarang": {
-    "description": "",
+    "description": "Bangarang application",
     "name": "bangarang",
-    "project_path": "playground/multimedia/bangarang",
+    "project_path": "multimedia/bangarang",
     "repo_path": "unmaintained/bangarang"
   },
   "basket": {
     "description": "Notes and to-dos organizer",
     "name": "basket",
-    "project_path": "playground/utils/basket",
+    "project_path": "utils/basket",
     "repo_path": "utilities/basket"
   },
   "bigscreen-application-launcher-skill": {
     "description": "Voice application launcher skill for Plasma Bigscreen",
     "name": "bigscreen-application-launcher-skill",
-    "project_path": "playground/utils/bigscreen-application-launcher-skill",
+    "project_path": "utils/bigscreen-application-launcher-skill",
     "repo_path": "plasma-bigscreen/bigscreen-application-launcher-skill"
   },
   "bigscreen-debos-image-rpi4": {
     "description": "Recipes and other materials needed to build a Plasma Bigscreen image for Raspberry Pi4 devices, using DebOS",
     "name": "bigscreen-debos-image-rpi4",
-    "project_path": "playground/utils/bigscreen-debos-image-rpi4",
+    "project_path": "utils/bigscreen-debos-image-rpi4",
     "repo_path": "plasma-bigscreen/bigscreen-debos-image-rpi4"
   },
   "bigscreen-image-settings": {
     "description": "Recipes and other materials needed to build Plasma Bigscreen images",
     "name": "bigscreen-image-settings",
-    "project_path": "playground/utils/bigscreen-image-settings",
+    "project_path": "utils/bigscreen-image-settings",
     "repo_path": "plasma-bigscreen/bigscreen-image-settings"
   },
   "bigscreen-platform-skill": {
     "description": "Platform control skill for Plasma Bigscreen, providing Window Management Features for Voice Applications on Bigscreen Platform",
     "name": "bigscreen-platform-skill",
-    "project_path": "playground/utils/bigscreen-platform-skill",
+    "project_path": "utils/bigscreen-platform-skill",
     "repo_path": "plasma-bigscreen/bigscreen-platform-skill"
   },
   "binschema": {
     "description": "Code generator that produces code to read Microsoft Office files",
     "name": "binschema",
-    "project_path": "playground/libs/binschema",
+    "project_path": "libs/binschema",
     "repo_path": "libraries/binschema"
   },
   "blinken": {
     "description": "Memory Enhancement Game",
     "name": "blinken",
-    "project_path": "kde/kdeedu/blinken",
+    "project_path": "kdeedu/blinken",
     "repo_path": "education/blinken"
   },
   "blogilo": {
@@ -488,7 +488,7 @@
   "bluedevil": {
     "description": "Bluedevil adds Bluetooth capabilities to KDE Plasma",
     "name": "bluedevil",
-    "project_path": "kde/workspace/bluedevil",
+    "project_path": "workspace/bluedevil",
     "repo_path": "plasma/bluedevil"
   },
   "bluez-qt": {
@@ -524,13 +524,13 @@
   "bomber": {
     "description": "Bomber is a single player arcade game",
     "name": "bomber",
-    "project_path": "kde/kdegames/bomber",
+    "project_path": "kdegames/bomber",
     "repo_path": "games/bomber"
   },
   "bonsai": {
     "description": "Mobile Git repository manager",
     "name": "bonsai",
-    "project_path": "playground/base/bonsai",
+    "project_path": "base/bonsai",
     "repo_path": "maui/bonsai"
   },
   "bookmanager": {
@@ -542,25 +542,25 @@
   "bovo": {
     "description": "Bovo is a Gomoku like game for two players",
     "name": "bovo",
-    "project_path": "kde/kdegames/bovo",
+    "project_path": "kdegames/bovo",
     "repo_path": "games/bovo"
   },
   "breeze": {
     "description": "Artwork, styles and assets for the Breeze visual style for the Plasma Desktop",
     "name": "breeze",
-    "project_path": "kde/workspace/breeze",
+    "project_path": "workspace/breeze",
     "repo_path": "plasma/breeze"
   },
   "breeze-grub": {
     "description": "GRUB theme for the Breeze visual style for the Plasma Desktop",
     "name": "breeze-grub",
-    "project_path": "kde/workspace/breeze-grub",
+    "project_path": "workspace/breeze-grub",
     "repo_path": "plasma/breeze-grub"
   },
   "breeze-gtk": {
     "description": "Breeze widget theme for GTK 2 and 3",
     "name": "breeze-gtk",
-    "project_path": "kde/workspace/breeze-gtk",
+    "project_path": "workspace/breeze-gtk",
     "repo_path": "plasma/breeze-gtk"
   },
   "breeze-icons": {
@@ -572,19 +572,19 @@
   "breeze-plymouth": {
     "description": "Plymouth theme for the Breeze visual style for the Plasma Desktop",
     "name": "breeze-plymouth",
-    "project_path": "kde/workspace/breeze-plymouth",
+    "project_path": "workspace/breeze-plymouth",
     "repo_path": "plasma/breeze-plymouth"
   },
   "brio": {
     "description": "Application for creating animations in Inkscape",
     "name": "brio",
-    "project_path": "playground/graphics/brio",
+    "project_path": "graphics/brio",
     "repo_path": "graphics/brio"
   },
   "brooklyn": {
     "description": "Protocol independent software which forwards messages between various chat services.",
     "name": "brooklyn",
-    "project_path": "playground/utils/brooklyn",
+    "project_path": "utils/brooklyn",
     "repo_path": "unmaintained/brooklyn"
   },
   "brprint3d": {
@@ -596,13 +596,13 @@
   "brun": {
     "description": "Maui Calculator app",
     "name": "brun",
-    "project_path": "playground/base/brun",
+    "project_path": "base/brun",
     "repo_path": "maui/brun"
   },
   "buho": {
     "description": "Task and Note Keeper",
     "name": "buho",
-    "project_path": "playground/base/buho",
+    "project_path": "base/buho",
     "repo_path": "maui/buho"
   },
   "cagibi": {
@@ -614,19 +614,19 @@
   "calamares-bigscreen-branding": {
     "description": "Plasma Bigscreen branding and customization for Calamares",
     "name": "calamares-bigscreen-branding",
-    "project_path": "playground/utils/calamares-bigscreen-branding",
+    "project_path": "utils/calamares-bigscreen-branding",
     "repo_path": "plasma-bigscreen/calamares-bigscreen-branding"
   },
   "calendarsupport": {
     "description": "Library that provides calendar support for PIM",
     "name": "calendarsupport",
-    "project_path": "kde/pim/calendarsupport",
+    "project_path": "pim/calendarsupport",
     "repo_path": "pim/calendarsupport"
   },
   "calindori": {
     "description": "Calendar for Plasma Mobile",
     "name": "calindori",
-    "project_path": "extragear/pim/calindori",
+    "project_path": "pim/calindori",
     "repo_path": "plasma-mobile/calindori"
   },
   "calligra": {
@@ -650,29 +650,35 @@
   "cantor": {
     "description": "Front end to powerful mathematics and statistics packages",
     "name": "cantor",
-    "project_path": "kde/kdeedu/cantor",
+    "project_path": "kdeedu/cantor",
     "repo_path": "education/cantor"
   },
   "cervisia": {
     "description": "GUI for CVS",
     "name": "cervisia",
-    "project_path": "kde/kdesdk/cervisia",
+    "project_path": "kdesdk/cervisia",
     "repo_path": "sdk/cervisia"
   },
+  "chessament": {
+    "description": "Chess tournament manager",
+    "name": "chessament",
+    "project_path": "games/chessament",
+    "repo_path": "games/chessament"
+  },
   "chocolatey-packaging": {
     "description": "Packaging information necessary to generate Chocolatey.org packages",
     "name": "chocolatey-packaging",
-    "project_path": "playground/devtools/chocolatey-packaging",
+    "project_path": "devtools/chocolatey-packaging",
     "repo_path": "packaging/chocolatey-packaging"
   },
   "choqok": {
     "description": "Microblogging client by KDE",
     "name": "choqok",
-    "project_path": "extragear/network/choqok",
+    "project_path": "network/choqok",
     "repo_path": "network/choqok"
   },
   "cirkuit": {
-    "description": "KDE interface for LaTeX graphic tools (such as TikZ, Gnuplot, Circuit Macros) to produce publication-ready pictures.\n\nPlease use \"bugs.kde.org\":https://bugs.kde.org/wizard.cgi?package=cirkuit&kbugreport=1 to file bug reports and wishes.",
+    "description": "KDE interface for LaTeX graphic tools (such as TikZ, Gnuplot, Circuit Macros) to produce publication-ready pictures",
     "name": "cirkuit",
     "project_path": "unmaintained/cirkuit",
     "repo_path": "unmaintained/cirkuit"
@@ -680,7 +686,7 @@
   "clazy": {
     "description": "Qt-oriented static code analyzer based on the Clang framework",
     "name": "clazy",
-    "project_path": "extragear/sdk/clazy",
+    "project_path": "sdk/clazy",
     "repo_path": "sdk/clazy"
   },
   "cmark": {
@@ -692,19 +698,19 @@
   "cmetronome": {
     "description": "Command line metronome",
     "name": "cmetronome",
-    "project_path": "playground/utils/cmetronome",
+    "project_path": "utils/cmetronome",
     "repo_path": "unmaintained/cmetronome"
   },
   "cocoon": {
     "description": "A GUI for Git.",
     "name": "cocoon",
-    "project_path": "playground/sdk/cocoon",
+    "project_path": "sdk/cocoon",
     "repo_path": "unmaintained/cocoon"
   },
   "codevis": {
     "description": "Codevis is an analysis and visualization tool designed to assist in code maintenance for C++ codebases.",
     "name": "codevis",
-    "project_path": "playground/sdk/codevis",
+    "project_path": "sdk/codevis",
     "repo_path": "sdk/codevis"
   },
   "colibri": {
@@ -716,13 +722,13 @@
   "colord-kde": {
     "description": "Provides interfaces and session daemon to colord",
     "name": "colord-kde",
-    "project_path": "playground/graphics/colord-kde",
+    "project_path": "graphics/colord-kde",
     "repo_path": "graphics/colord-kde"
   },
   "confine": {
     "description": "Replacement to the KIOSK tool",
     "name": "confine",
-    "project_path": "playground/utils/confine",
+    "project_path": "utils/confine",
     "repo_path": "utilities/confine"
   },
   "conquirere": {
@@ -764,19 +770,19 @@
   "croutons": {
     "description": "Library for asynchronous Qt, including QML-friendly futures and C++20 coroutine integration",
     "name": "croutons",
-    "project_path": "extragear/libs/croutons",
+    "project_path": "libs/croutons",
     "repo_path": "libraries/croutons"
   },
   "crow-translate": {
     "description": "Application that allows you to translate and speak text",
     "name": "crow-translate",
-    "project_path": "kde/office/crow-translate",
+    "project_path": "office/crow-translate",
     "repo_path": "office/crow-translate"
   },
   "cutehmi": {
     "description": "Open-source HMI (Human Machine Interface) software written in C++ and QML",
     "name": "cutehmi",
-    "project_path": "playground/base/cutehmi",
+    "project_path": "base/cutehmi",
     "repo_path": "sdk/cutehmi"
   },
   "cutepaste": {
@@ -788,19 +794,19 @@
   "cxx-kde-frameworks": {
     "description": "Extension Crate for cxx-qt which allows the use of KDE Frameworks in Rust software",
     "name": "cxx-kde-frameworks",
-    "project_path": "playground/libs/cxx-kde-frameworks",
+    "project_path": "libs/cxx-kde-frameworks",
     "repo_path": "libraries/cxx-kde-frameworks"
   },
   "cxx11-cmake-modules": {
     "description": "CMake modules for detecting C++11 features supported by the compiler",
     "name": "cxx11-cmake-modules",
-    "project_path": "playground/base/cxx11-cmake-modules",
+    "project_path": "base/cxx11-cmake-modules",
     "repo_path": "libraries/cxx11-cmake-modules"
   },
   "daykountdown": {
     "description": "A simple date countdown app written for KDE Plasma, using Kirigami.",
     "name": "daykountdown",
-    "project_path": "playground/utilities/daykountdown",
+    "project_path": "utilities/daykountdown",
     "repo_path": "utilities/daykountdown"
   },
   "declarative-plasmoids": {
@@ -818,19 +824,19 @@
   "dferry": {
     "description": "D-Bus library and tools",
     "name": "dferry",
-    "project_path": "playground/sdk/dferry",
+    "project_path": "sdk/dferry",
     "repo_path": "sdk/dferry"
   },
   "digikam": {
     "description": "digiKam is an advanced open-source digital photo management application that runs on Linux, Windows, and MacOS. The application provides a comprehensive set of tools for importing, managing, editing, and sharing photos and raw files.",
     "name": "digikam",
-    "project_path": "extragear/graphics/digikam",
+    "project_path": "graphics/digikam",
     "repo_path": "graphics/digikam"
   },
   "digikam-doc": {
     "description": "Documentation for the digiKam photo management application",
     "name": "digikam-doc",
-    "project_path": "extragear/graphics/digikam/digikam-doc",
+    "project_path": "graphics/digikam/digikam-doc",
     "repo_path": "documentation/digikam-doc"
   },
   "digikam-software-compilation": {
@@ -842,25 +848,25 @@
   "digikam-test-data": {
     "description": "Data required to support running unit tests for digiKam",
     "name": "digikam-test-data",
-    "project_path": "extragear/graphics/digikam-test-data",
+    "project_path": "graphics/digikam-test-data",
     "repo_path": "graphics/digikam-test-data"
   },
   "discover": {
     "description": "Helps you find and install applications, games, and tools",
     "name": "discover",
-    "project_path": "kde/workspace/discover",
+    "project_path": "workspace/discover",
     "repo_path": "plasma/discover"
   },
   "distro-release-notifier": {
-    "description": "",
+    "description": "Distribution release notifier",
     "name": "distro-release-notifier",
-    "project_path": "playground/base/distro-release-notifier",
+    "project_path": "base/distro-release-notifier",
     "repo_path": "system/distro-release-notifier"
   },
   "docker-neon-all": {
     "description": "Docker packaging environment for KDE Neon, including everything",
     "name": "docker-neon-all",
-    "project_path": "playground/packaging/docker-neon-all",
+    "project_path": "packaging/docker-neon-all",
     "repo_path": "packaging/docker-neon-all"
   },
   "documentation-develop-kde-org": {
@@ -876,7 +882,7 @@
     "repo_path": "documentation/docs-kdenlive-org"
   },
   "documentation-docs-krita-org": {
-    "description": "The Krita Manual. Built with Sphinx by Jenkins, available online at https://docs.krita.org\r\n\r\nCheck the krita_manual_readme.rst on how to help us!",
+    "description": "The Krita Manual available online at https://docs.krita.org",
     "name": "documentation-docs-krita-org",
     "project_path": "documentation/docs-krita-org",
     "repo_path": "documentation/docs-krita-org"
@@ -914,37 +920,37 @@
   "dolphin": {
     "description": "File manager by KDE",
     "name": "dolphin",
-    "project_path": "kde/applications/dolphin",
+    "project_path": "applications/dolphin",
     "repo_path": "system/dolphin"
   },
   "dolphin-plugins": {
     "description": "Plugins for Dolphin",
     "name": "dolphin-plugins",
-    "project_path": "kde/kdesdk/dolphin-plugins",
+    "project_path": "kdesdk/dolphin-plugins",
     "repo_path": "sdk/dolphin-plugins"
   },
   "doxyqml": {
     "description": "Doxygen filter to allow generation of API Documentation for QML",
     "name": "doxyqml",
-    "project_path": "playground/sdk/doxyqml",
+    "project_path": "sdk/doxyqml",
     "repo_path": "sdk/doxyqml"
   },
   "dragon": {
     "description": "Multimedia player with the focus on simplicity, not features",
     "name": "dragon",
-    "project_path": "kde/kdemultimedia/dragon",
+    "project_path": "kdemultimedia/dragon",
     "repo_path": "multimedia/dragon"
   },
   "drkonqi": {
     "description": "Crash handler for KDE software",
     "name": "drkonqi",
-    "project_path": "kde/workspace/drkonqi",
+    "project_path": "workspace/drkonqi",
     "repo_path": "plasma/drkonqi"
   },
   "drkonqi-pk-debug-installer": {
     "description": "PackageKit based debug package installer (for debian-like distros) for DrKonqi",
     "name": "drkonqi-pk-debug-installer",
-    "project_path": "playground/base/drkonqi-pk-debug-installer",
+    "project_path": "base/drkonqi-pk-debug-installer",
     "repo_path": "system/drkonqi-pk-debug-installer"
   },
   "dummy": {
@@ -962,19 +968,19 @@
   "elf-dissector": {
     "description": "Tools for inspecting, analyzing and optimizing ELF files",
     "name": "elf-dissector",
-    "project_path": "extragear/sdk/elf-dissector",
+    "project_path": "sdk/elf-dissector",
     "repo_path": "sdk/elf-dissector"
   },
   "elisa": {
     "description": "Simple music player aiming to provide a nice experience for its users",
     "name": "elisa",
-    "project_path": "kde/kdemultimedia/elisa",
+    "project_path": "kdemultimedia/elisa",
     "repo_path": "multimedia/elisa"
   },
   "eloquens": {
     "description": "Generate the lorem ipsum text",
     "name": "eloquens",
-    "project_path": "kdereview/eloquens",
+    "project_path": "eloquens",
     "repo_path": "sdk/eloquens"
   },
   "emerge": {
@@ -992,7 +998,7 @@
   "eventviews": {
     "description": "Library for displaying and creating events and calendars",
     "name": "eventviews",
-    "project_path": "kde/pim/eventviews",
+    "project_path": "pim/eventviews",
     "repo_path": "pim/eventviews"
   },
   "extra-cmake-modules": {
@@ -1010,43 +1016,43 @@
   "falkon": {
     "description": "Cross-platform Qt-based web browser",
     "name": "falkon",
-    "project_path": "extragear/network/falkon",
+    "project_path": "network/falkon",
     "repo_path": "network/falkon"
   },
   "ffmpegthumbs": {
     "description": "FFmpeg-based thumbnail creator for video files",
     "name": "ffmpegthumbs",
-    "project_path": "kde/kdemultimedia/ffmpegthumbs",
+    "project_path": "kdemultimedia/ffmpegthumbs",
     "repo_path": "multimedia/ffmpegthumbs"
   },
   "fielding": {
     "description": "A simple REST API testing tool",
     "name": "fielding",
-    "project_path": "playground/utils/fielding",
+    "project_path": "utils/fielding",
     "repo_path": "utilities/fielding"
   },
   "filelight": {
     "description": "Quickly visualize your disk space usage",
     "name": "filelight",
-    "project_path": "kde/kdeutils/filelight",
+    "project_path": "kdeutils/filelight",
     "repo_path": "utilities/filelight"
   },
   "flatpak-kcm": {
     "description": "Flatpak Permissions Management KCM",
     "name": "flatpak-kcm",
-    "project_path": "kde/workspace/flatpak-kcm",
+    "project_path": "workspace/flatpak-kcm",
     "repo_path": "plasma/flatpak-kcm"
   },
   "flatpak-kde-applications": {
     "description": "Flatpak packaging files for some KDE Applications",
     "name": "flatpak-kde-applications",
-    "project_path": "playground/packaging/flatpak-kde-applications",
+    "project_path": "packaging/flatpak-kde-applications",
     "repo_path": "packaging/flatpak-kde-applications"
   },
   "flatpak-kde-runtime": {
     "description": "Files to generate a repository with org.kde.Platform and Sdk",
     "name": "flatpak-kde-runtime",
-    "project_path": "playground/packaging/flatpak-kde-runtime",
+    "project_path": "packaging/flatpak-kde-runtime",
     "repo_path": "packaging/flatpak-kde-runtime"
   },
   "flickr-runner": {
@@ -1058,7 +1064,7 @@
   "foss-public-alert-server": {
     "description": "Open source server that allows desktop applications to receive near real-time push notifications about emergency alerts worldwide.",
     "name": "foss-public-alert-server",
-    "project_path": "playground/www/foss-public-alert-server",
+    "project_path": "www/foss-public-alert-server",
     "repo_path": "webapps/foss-public-alert-server"
   },
   "frameworkintegration": {
@@ -1070,7 +1076,7 @@
   "francis": {
     "description": "Track your time",
     "name": "francis",
-    "project_path": "extragear/utils/francis",
+    "project_path": "utils/francis",
     "repo_path": "utilities/francis"
   },
   "futuresql": {
@@ -1082,19 +1088,19 @@
   "gcompris": {
     "description": "High-quality educational software suite for children aged 2 to 10",
     "name": "gcompris",
-    "project_path": "extragear/edu/gcompris",
+    "project_path": "edu/gcompris",
     "repo_path": "education/gcompris"
   },
   "gcompris-data": {
     "description": "Data files for GCompris",
     "name": "gcompris-data",
-    "project_path": "extragear/edu/gcompris-data",
+    "project_path": "edu/gcompris-data",
     "repo_path": "education/gcompris-data"
   },
   "geonames-data": {
     "description": "Cache of geo name exports from geonames.org",
     "name": "geonames-data",
-    "project_path": "playground/packaging/geonames-data",
+    "project_path": "packaging/geonames-data",
     "repo_path": "packaging/geonames-data"
   },
   "gestures-kde": {
@@ -1106,19 +1112,19 @@
   "ghostwriter": {
     "description": "Text editor for Markdown",
     "name": "ghostwriter",
-    "project_path": "kde/office/ghostwriter",
+    "project_path": "office/ghostwriter",
     "repo_path": "office/ghostwriter"
   },
   "ginkgo": {
     "description": "Ginkgo is a generic resource navigator and editor for Nepomuk, the KDE semantic toolkit.",
     "name": "ginkgo",
-    "project_path": "playground/utils/ginkgo",
+    "project_path": "utils/ginkgo",
     "repo_path": "unmaintained/ginkgo"
   },
   "git-lab": {
     "description": "Command-line client for GitLab",
     "name": "git-lab",
-    "project_path": "playground/sdk/git-lab",
+    "project_path": "sdk/git-lab",
     "repo_path": "sdk/git-lab"
   },
   "glaxnimate": {
@@ -1154,49 +1160,49 @@
   "granatier": {
     "description": "Granatier is a clone of the classic Bomberman game",
     "name": "granatier",
-    "project_path": "kde/kdegames/granatier",
+    "project_path": "kdegames/granatier",
     "repo_path": "games/granatier"
   },
   "grantlee-editor": {
     "description": "Utilities and tools to manage themes in KDE PIM applications",
     "name": "grantlee-editor",
-    "project_path": "kde/pim/grantlee-editor",
+    "project_path": "pim/grantlee-editor",
     "repo_path": "pim/grantlee-editor"
   },
   "grantleetheme": {
     "description": "Library that provides Grantlee theme support",
     "name": "grantleetheme",
-    "project_path": "kde/pim/grantleetheme",
+    "project_path": "pim/grantleetheme",
     "repo_path": "pim/grantleetheme"
   },
   "gwenview": {
     "description": "Image viewer by KDE",
     "name": "gwenview",
-    "project_path": "kde/kdegraphics/gwenview",
+    "project_path": "kdegraphics/gwenview",
     "repo_path": "graphics/gwenview"
   },
   "haruna": {
     "description": "Open source video player built with Qt/QML and libmpv.",
     "name": "haruna",
-    "project_path": "kde/kdemultimedia/haruna",
+    "project_path": "kdemultimedia/haruna",
     "repo_path": "multimedia/haruna"
   },
   "hash-o-matic": {
     "description": "Simple hash validator allowing to compare two files, generate the checksum of a file and verify if a hash matches a file.",
     "name": "hash-o-matic",
-    "project_path": "extragear/utils/hash-o-matic",
+    "project_path": "utils/hash-o-matic",
     "repo_path": "utilities/hash-o-matic"
   },
   "heaptrack": {
     "description": "A heap memory profiler for Linux",
     "name": "heaptrack",
-    "project_path": "extragear/sdk/heaptrack",
+    "project_path": "sdk/heaptrack",
     "repo_path": "sdk/heaptrack"
   },
   "homebrew-kde": {
     "description": "Homebrew formulas for building KDE software on macOS",
     "name": "homebrew-kde",
-    "project_path": "playground/devtools/homebrew-kde",
+    "project_path": "devtools/homebrew-kde",
     "repo_path": "packaging/homebrew-kde"
   },
   "homerun": {
@@ -1208,37 +1214,37 @@
   "ikona": {
     "description": "Icon editing companion",
     "name": "ikona",
-    "project_path": "extragear/sdk/ikona",
+    "project_path": "sdk/ikona",
     "repo_path": "sdk/ikona"
   },
   "incidenceeditor": {
     "description": "Library that provides calendar incidence editor",
     "name": "incidenceeditor",
-    "project_path": "kde/pim/incidenceeditor",
+    "project_path": "pim/incidenceeditor",
     "repo_path": "pim/incidenceeditor"
   },
   "index-fm": {
     "description": "Multi-platform file manager",
     "name": "index-fm",
-    "project_path": "playground/base/index-fm",
+    "project_path": "base/index-fm",
     "repo_path": "maui/index-fm"
   },
   "inqlude-client": {
     "description": "Command-line client for inqlude.org",
     "name": "inqlude-client",
-    "project_path": "playground/sdk/inqlude-client",
+    "project_path": "sdk/inqlude-client",
     "repo_path": "sdk/inqlude-client"
   },
   "isoimagewriter": {
     "description": "Program to write hybrid ISO files onto USB disks",
     "name": "isoimagewriter",
-    "project_path": "extragear/utils/isoimagewriter",
+    "project_path": "utils/isoimagewriter",
     "repo_path": "utilities/isoimagewriter"
   },
   "itinerary": {
     "description": "Itinerary and boarding pass management application",
     "name": "itinerary",
-    "project_path": "kde/pim/itinerary",
+    "project_path": "pim/itinerary",
     "repo_path": "pim/itinerary"
   },
   "jovie": {
@@ -1256,19 +1262,19 @@
   "juk": {
     "description": "Audio jukebox app, supporting collections of MP3, Ogg Vorbis and FLAC audio files",
     "name": "juk",
-    "project_path": "kde/kdemultimedia/juk",
+    "project_path": "kdemultimedia/juk",
     "repo_path": "multimedia/juk"
   },
   "jungle": {
     "description": "Jungle is an absolutely awesome video player for managing your videos (movies, tvshows, etc)",
     "name": "jungle",
-    "project_path": "playground/multimedia/jungle",
+    "project_path": "multimedia/jungle",
     "repo_path": "unmaintained/jungle"
   },
   "k3b": {
     "description": "Full-featured CD/DVD/Blu-ray burning and ripping application",
     "name": "k3b",
-    "project_path": "kde/kdemultimedia/k3b",
+    "project_path": "kdemultimedia/k3b",
     "repo_path": "multimedia/k3b"
   },
   "kaccessible": {
@@ -1280,121 +1286,127 @@
   "kaccounts-integration": {
     "description": "Online account management system and its Plasma integration components",
     "name": "kaccounts-integration",
-    "project_path": "kde/kdenetwork/kaccounts-integration",
+    "project_path": "kdenetwork/kaccounts-integration",
     "repo_path": "network/kaccounts-integration"
   },
   "kaccounts-mobile": {
     "description": "Collection of things for KAccounts targeted for Plasma Mobile",
     "name": "kaccounts-mobile",
-    "project_path": "playground/mobile/kaccounts-mobile",
+    "project_path": "mobile/kaccounts-mobile",
     "repo_path": "plasma-mobile/kaccounts-mobile"
   },
   "kaccounts-providers": {
     "description": "Online account providers for the KAccounts system",
     "name": "kaccounts-providers",
-    "project_path": "kde/kdenetwork/kaccounts-providers",
+    "project_path": "kdenetwork/kaccounts-providers",
     "repo_path": "network/kaccounts-providers"
   },
   "kactivitymanagerd": {
     "description": "System service to manage user's activities, track the usage patterns etc.",
     "name": "kactivitymanagerd",
-    "project_path": "kde/workspace/kactivitymanagerd",
+    "project_path": "workspace/kactivitymanagerd",
     "repo_path": "plasma/kactivitymanagerd"
   },
   "kaddressbook": {
     "description": "Address book application to manage your contacts",
     "name": "kaddressbook",
-    "project_path": "kde/pim/kaddressbook",
+    "project_path": "pim/kaddressbook",
     "repo_path": "pim/kaddressbook"
   },
   "kaffeine": {
     "description": "Media player with support for digital television (DVB-C/S/S2/T, ATSC, CI/CAM)",
     "name": "kaffeine",
-    "project_path": "extragear/multimedia/kaffeine",
+    "project_path": "multimedia/kaffeine",
     "repo_path": "multimedia/kaffeine"
   },
+  "kaichat": {
+    "description": "Chat interface for AI models such as ollama",
+    "name": "kaichat",
+    "project_path": "utilities/kaichat",
+    "repo_path": "utilities/kaichat"
+  },
   "kaidan": {
     "description": "Modern chat app for every device",
     "name": "kaidan",
-    "project_path": "kdereview/kaidan",
+    "project_path": "kaidan",
     "repo_path": "network/kaidan"
   },
   "kairo": {
     "description": "Programmable timer",
     "name": "kairo",
-    "project_path": "playground/utils/kairo",
+    "project_path": "utils/kairo",
     "repo_path": "utilities/kairo"
   },
   "kajongg": {
     "description": "Mah Jongg - the ancient Chinese board game for 4 players",
     "name": "kajongg",
-    "project_path": "kde/kdegames/kajongg",
+    "project_path": "kdegames/kajongg",
     "repo_path": "games/kajongg"
   },
   "kalarm": {
     "description": "Application to manage alarms and other timer-based alerts on the desktop",
     "name": "kalarm",
-    "project_path": "kde/pim/kalarm",
+    "project_path": "pim/kalarm",
     "repo_path": "pim/kalarm"
   },
   "kalarmcal": {
     "description": "Calendar support for KAlarm",
     "name": "kalarmcal",
-    "project_path": "kde/pim/kalarmcal",
+    "project_path": "pim/kalarmcal",
     "repo_path": "pim/kalarmcal"
   },
   "kalgebra": {
     "description": "2D and 3D Graph Calculator",
     "name": "kalgebra",
-    "project_path": "kde/kdeedu/kalgebra",
+    "project_path": "kdeedu/kalgebra",
     "repo_path": "education/kalgebra"
   },
   "kalk": {
     "description": "Kalk is a powerful cross-platform calculator application built with the [Kirigami framework](https://kde.org/products/kirigami/)",
     "name": "kalk",
-    "project_path": "extragear/utils/kalk",
+    "project_path": "utils/kalk",
     "repo_path": "utilities/kalk"
   },
   "kalm": {
     "description": "Kalm can teach you different breathing techniques.",
     "name": "kalm",
-    "project_path": "kdereview/kalm",
+    "project_path": "kalm",
     "repo_path": "utilities/kalm"
   },
   "kalternatives": {
     "description": "Distribution alternatives configuration",
     "name": "kalternatives",
-    "project_path": "playground/sysadmin/kalternatives",
+    "project_path": "sysadmin/kalternatives",
     "repo_path": "system/kalternatives"
   },
   "kalzium": {
     "description": "Periodic Table of Elements",
     "name": "kalzium",
-    "project_path": "kde/kdeedu/kalzium",
+    "project_path": "kdeedu/kalzium",
     "repo_path": "education/kalzium"
   },
   "kamera": {
     "description": "KDE integration for gphoto2 cameras",
     "name": "kamera",
-    "project_path": "kde/kdegraphics/kamera",
+    "project_path": "kdegraphics/kamera",
     "repo_path": "graphics/kamera"
   },
   "kamoso": {
     "description": "Application to take pictures and videos with your webcam",
     "name": "kamoso",
-    "project_path": "kde/kdemultimedia/kamoso",
+    "project_path": "kdemultimedia/kamoso",
     "repo_path": "multimedia/kamoso"
   },
   "kanagram": {
     "description": "Letter Order Game",
     "name": "kanagram",
-    "project_path": "kde/kdeedu/kanagram",
+    "project_path": "kdeedu/kanagram",
     "repo_path": "education/kanagram"
   },
   "kanalytics": {
     "description": "KAnalytics provides a library and a set of tools to analyze system information and upload it to KDE servers.",
     "name": "kanalytics",
-    "project_path": "playground/utils/kanalytics",
+    "project_path": "utils/kanalytics",
     "repo_path": "unmaintained/kanalytics"
   },
   "kannasaver": {
@@ -1418,13 +1430,13 @@
   "kapman": {
     "description": "Kapman is a clone of the well known game Pac-Man",
     "name": "kapman",
-    "project_path": "kde/kdegames/kapman",
+    "project_path": "kdegames/kapman",
     "repo_path": "games/kapman"
   },
   "kapptemplate": {
     "description": "Factory for the easy creation of KDE/Qt components and programs",
     "name": "kapptemplate",
-    "project_path": "kde/kdesdk/kapptemplate",
+    "project_path": "kdesdk/kapptemplate",
     "repo_path": "sdk/kapptemplate"
   },
   "karchive": {
@@ -1436,43 +1448,43 @@
   "kard": {
     "description": "Memory-like game for kids",
     "name": "kard",
-    "project_path": "playground/edu/kard",
+    "project_path": "edu/kard",
     "repo_path": "education/kard"
   },
   "karp": {
     "description": "Simple PDF editor to arrange, merge and improve PDF file(s)",
     "name": "karp",
-    "project_path": "playground/graphics/karp",
+    "project_path": "graphics/karp",
     "repo_path": "graphics/karp"
   },
   "kartesio": {
     "description": "Calculate best fit curves with experimental points using regression or neural networks",
     "name": "kartesio",
-    "project_path": "playground/edu/kartesio",
+    "project_path": "edu/kartesio",
     "repo_path": "education/kartesio"
   },
   "kasts": {
     "description": "Kirigami-based podcast player",
     "name": "kasts",
-    "project_path": "extragear/multimedia/kasts",
+    "project_path": "multimedia/kasts",
     "repo_path": "multimedia/kasts"
   },
   "kasync": {
     "description": "C++ library for controlling asynchronous tasks",
     "name": "kasync",
-    "project_path": "playground/libs/kasync",
+    "project_path": "libs/kasync",
     "repo_path": "libraries/kasync"
   },
   "kate": {
     "description": "Advanced text editor",
     "name": "kate",
-    "project_path": "kde/applications/kate",
+    "project_path": "applications/kate",
     "repo_path": "utilities/kate"
   },
   "katomic": {
     "description": "Katomic is a fun and educational game built around molecular geometry",
     "name": "katomic",
-    "project_path": "kde/kdegames/katomic",
+    "project_path": "kdegames/katomic",
     "repo_path": "games/katomic"
   },
   "kaudiocreator": {
@@ -1490,37 +1502,37 @@
   "kbackup": {
     "description": "Backup program with an easy-to-use interface",
     "name": "kbackup",
-    "project_path": "kde/kdeutils/kbackup",
+    "project_path": "kdeutils/kbackup",
     "repo_path": "utilities/kbackup"
   },
   "kbibtex": {
     "description": "An editor for bibliographies used with LaTeX",
     "name": "kbibtex",
-    "project_path": "extragear/office/kbibtex",
+    "project_path": "office/kbibtex",
     "repo_path": "office/kbibtex"
   },
   "kbibtex-testset": {
     "description": "Testing data for KBibTex",
     "name": "kbibtex-testset",
-    "project_path": "extragear/office/kbibtex-testset",
+    "project_path": "office/kbibtex-testset",
     "repo_path": "office/kbibtex-testset"
   },
   "kblackbox": {
     "description": "KBlackBox is a game of hide and seek played on a grid of boxes",
     "name": "kblackbox",
-    "project_path": "kde/kdegames/kblackbox",
+    "project_path": "kdegames/kblackbox",
     "repo_path": "games/kblackbox"
   },
   "kblocks": {
     "description": "KBlocks is the classic falling blocks game",
     "name": "kblocks",
-    "project_path": "kde/kdegames/kblocks",
+    "project_path": "kdegames/kblocks",
     "repo_path": "games/kblocks"
   },
   "kblog": {
     "description": "Support for reading various blog feeds",
     "name": "kblog",
-    "project_path": "kde/pim/kblog",
+    "project_path": "pim/kblog",
     "repo_path": "pim/kblog"
   },
   "kbookmarks": {
@@ -1532,31 +1544,31 @@
   "kbounce": {
     "description": "KBounce is a single player arcade game with the elements of puzzle",
     "name": "kbounce",
-    "project_path": "kde/kdegames/kbounce",
+    "project_path": "kdegames/kbounce",
     "repo_path": "games/kbounce"
   },
   "kbreakout": {
     "description": "KBreakOut is a Breakout-like game. Its objective is to destroy as many bricks as possible without losing the ball.",
     "name": "kbreakout",
-    "project_path": "kde/kdegames/kbreakout",
+    "project_path": "kdegames/kbreakout",
     "repo_path": "games/kbreakout"
   },
   "kbruch": {
     "description": "Practice Fractions",
     "name": "kbruch",
-    "project_path": "kde/kdeedu/kbruch",
+    "project_path": "kdeedu/kbruch",
     "repo_path": "education/kbruch"
   },
   "kcachegrind": {
     "description": "GUI to profilers such as Valgrind",
     "name": "kcachegrind",
-    "project_path": "kde/kdesdk/kcachegrind",
+    "project_path": "kdesdk/kcachegrind",
     "repo_path": "sdk/kcachegrind"
   },
   "kcalc": {
     "description": "Calculator offering everything a scientific calculator does, and more",
     "name": "kcalc",
-    "project_path": "kde/kdeutils/kcalc",
+    "project_path": "kdeutils/kcalc",
     "repo_path": "utilities/kcalc"
   },
   "kcalendarcore": {
@@ -1568,43 +1580,43 @@
   "kcalutils": {
     "description": "Library to assist working with calendars",
     "name": "kcalutils",
-    "project_path": "kde/pim/kcalutils",
+    "project_path": "pim/kcalutils",
     "repo_path": "pim/kcalutils"
   },
   "kcgroups": {
     "description": "Library for easy access to running apps and their control groups resources",
     "name": "kcgroups",
-    "project_path": "kdereview/kcgroups",
+    "project_path": "kcgroups",
     "repo_path": "libraries/kcgroups"
   },
   "kcharselect": {
     "description": "Tool to select and copy special characters from all installed fonts",
     "name": "kcharselect",
-    "project_path": "kde/kdeutils/kcharselect",
+    "project_path": "kdeutils/kcharselect",
     "repo_path": "utilities/kcharselect"
   },
   "kclock": {
     "description": "Clock app for Plasma Mobile",
     "name": "kclock",
-    "project_path": "extragear/utils/kclock",
+    "project_path": "utils/kclock",
     "repo_path": "utilities/kclock"
   },
   "kcm-grub2": {
     "description": "KDE Control Module for configuring the GRUB bootloader",
     "name": "kcm-grub2",
-    "project_path": "extragear/sysadmin/kcm-grub2",
+    "project_path": "sysadmin/kcm-grub2",
     "repo_path": "system/kcm-grub2"
   },
   "kcm-userconfig": {
     "description": "A System Settings module for managing users and groups on your system.",
     "name": "kcm-userconfig",
-    "project_path": "playground/sysadmin/kcm-userconfig",
+    "project_path": "sysadmin/kcm-userconfig",
     "repo_path": "unmaintained/kcm-userconfig"
   },
   "kcmgrub2": {
     "description": "Kcm module that manages the most common settings of grub2",
     "name": "kcmgrub2",
-    "project_path": "playground/sysadmin/kcmgrub2",
+    "project_path": "sysadmin/kcmgrub2",
     "repo_path": "unmaintained/kcmgrub2"
   },
   "kcmutils": {
@@ -1622,7 +1634,7 @@
   "kcolorchooser": {
     "description": "A small utility to select a color",
     "name": "kcolorchooser",
-    "project_path": "kde/kdegraphics/kcolorchooser",
+    "project_path": "kdegraphics/kcolorchooser",
     "repo_path": "graphics/kcolorchooser"
   },
   "kcoloredit": {
@@ -1676,7 +1688,7 @@
   "kcron": {
     "description": "Task scheduler by KDE",
     "name": "kcron",
-    "project_path": "kde/kdeadmin/kcron",
+    "project_path": "kdeadmin/kcron",
     "repo_path": "system/kcron"
   },
   "kcwsh": {
@@ -1694,13 +1706,13 @@
   "kdav2": {
     "description": "DAV protocol implementation with KJobs",
     "name": "kdav2",
-    "project_path": "playground/pim/kdav2",
+    "project_path": "pim/kdav2",
     "repo_path": "pim/kdav2"
   },
   "kdb": {
     "description": "Database connectivity and creation framework for various database vendors",
     "name": "kdb",
-    "project_path": "extragear/libs/kdb",
+    "project_path": "libs/kdb",
     "repo_path": "libraries/kdb"
   },
   "kdbusaddons": {
@@ -1736,53 +1748,53 @@
   "kde-builder": {
     "description": "A tool to streamline the process of setting up and maintaining a development environment for KDE software.",
     "name": "kde-builder",
-    "project_path": "playground/sdk/kde-builder",
+    "project_path": "sdk/kde-builder",
     "repo_path": "sdk/kde-builder"
   },
   "kde-cli-tools": {
     "description": "Tools based on KDE Frameworks 5 to better interact with the system",
     "name": "kde-cli-tools",
-    "project_path": "kde/workspace/kde-cli-tools",
+    "project_path": "workspace/kde-cli-tools",
     "repo_path": "plasma/kde-cli-tools"
   },
   "kde-dev-scripts": {
     "description": "Scripts and setting files useful during development of KDE software",
     "name": "kde-dev-scripts",
-    "project_path": "kde/kdesdk/kde-dev-scripts",
+    "project_path": "kdesdk/kde-dev-scripts",
     "repo_path": "sdk/kde-dev-scripts"
   },
   "kde-dev-utils": {
     "description": "Small utilities for developers using KDE/Qt libs/frameworks",
     "name": "kde-dev-utils",
-    "project_path": "kde/kdesdk/kde-dev-utils",
+    "project_path": "kdesdk/kde-dev-utils",
     "repo_path": "sdk/kde-dev-utils"
   },
   "kde-gtk-config": {
     "description": "Syncs KDE settings to GTK applications",
     "name": "kde-gtk-config",
-    "project_path": "kde/workspace/kde-gtk-config",
+    "project_path": "workspace/kde-gtk-config",
     "repo_path": "plasma/kde-gtk-config"
   },
   "kde-gui-test": {
     "description": "Tool for emulating user behaviour for energy consumption measurements",
     "name": "kde-gui-test",
-    "project_path": "playground/sdk/kde-gui-test",
+    "project_path": "sdk/kde-gui-test",
     "repo_path": "sdk/kde-gui-test"
   },
   "kde-inotify-survey": {
     "description": "Tooling for monitoring inotify limits and informing the user when they have been or about to be reached.",
     "name": "kde-inotify-survey",
-    "project_path": "extragear/system/kde-inotify-survey",
+    "project_path": "system/kde-inotify-survey",
     "repo_path": "system/kde-inotify-survey"
   },
   "kde-linux": {
-    "description": "",
+    "description": "KDE Linux project",
     "name": "kde-linux",
     "project_path": "kde-linux/kde-linux",
     "repo_path": "kde-linux/kde-linux"
   },
   "kde-linux-packages": {
-    "description": "",
+    "description": "Packages for KDE Linux",
     "name": "kde-linux-packages",
     "project_path": "kde-linux/kde-linux-packages",
     "repo_path": "kde-linux/kde-linux-packages"
@@ -1790,7 +1802,7 @@
   "kde-nomodeset": {
     "description": "Safe Graphics Mode Startup Utility",
     "name": "kde-nomodeset",
-    "project_path": "playground/base/kde-nomodeset",
+    "project_path": "base/kde-nomodeset",
     "repo_path": "system/kde-nomodeset"
   },
   "kde-now": {
@@ -1805,10 +1817,16 @@
     "project_path": "others/kde-promo",
     "repo_path": "unmaintained/kde-promo"
   },
+  "kde-qdoc-common": {
+    "description": "Common files for KDE's API documentation (using QDoc)",
+    "name": "kde-qdoc-common",
+    "project_path": "sdk/kde-qdoc-common",
+    "repo_path": "sdk/kde-qdoc-common"
+  },
   "kde-ruleset": {
     "description": "svn2git rules files and support scripts for KDE's SVN-to-Git migration",
     "name": "kde-ruleset",
-    "project_path": "playground/sdk/kde-ruleset",
+    "project_path": "sdk/kde-ruleset",
     "repo_path": "sdk/kde-ruleset"
   },
   "kde-runtime": {
@@ -1820,13 +1838,13 @@
   "kde-vdg-extras": {
     "description": "Colour schemes, avatars and other additional visual assets for KDE Software created by the KDE VDG",
     "name": "kde-vdg-extras",
-    "project_path": "playground/artwork/kde-vdg-extras",
+    "project_path": "artwork/kde-vdg-extras",
     "repo_path": "plasma/kde-vdg-extras"
   },
   "kde-workspace": {
     "description": "Provides the interface and basic tools for the KDE workspace.",
     "name": "kde-workspace",
-    "project_path": "kde/kde-workspace",
+    "project_path": "kde-workspace",
     "repo_path": "unmaintained/kde-workspace"
   },
   "kde1": {
@@ -1910,7 +1928,7 @@
   "kdebugsettings": {
     "description": "Application to choose which QLoggingCategory are displayed",
     "name": "kdebugsettings",
-    "project_path": "kde/kdeutils/kdebugsettings",
+    "project_path": "kdeutils/kdebugsettings",
     "repo_path": "utilities/kdebugsettings"
   },
   "kdeclarative": {
@@ -1922,37 +1940,37 @@
   "kdeconnect-android": {
     "description": "Native Android port of the KDE Connect Qt app",
     "name": "kdeconnect-android",
-    "project_path": "extragear/network/kdeconnect-android",
+    "project_path": "network/kdeconnect-android",
     "repo_path": "network/kdeconnect-android"
   },
   "kdeconnect-ios": {
     "description": "Native iOS port of KDE Connect",
     "name": "kdeconnect-ios",
-    "project_path": "playground/network/kdeconnect-ios",
+    "project_path": "network/kdeconnect-ios",
     "repo_path": "network/kdeconnect-ios"
   },
   "kdeconnect-kde": {
     "description": "Multi-platform app that allows your devices to communicate",
     "name": "kdeconnect-kde",
-    "project_path": "kde/kdenetwork/kdeconnect-kde",
+    "project_path": "kdenetwork/kdeconnect-kde",
     "repo_path": "network/kdeconnect-kde"
   },
   "kdeconnect-meta": {
     "description": "Coordination for multi-platform applications that allows your devices to communicate",
     "name": "kdeconnect-meta",
-    "project_path": "kde/kdenetwork/kdeconnect-meta",
+    "project_path": "kdenetwork/kdeconnect-meta",
     "repo_path": "network/kdeconnect-meta"
   },
   "kdecoration": {
     "description": "Plugin-based library to create window decorations",
     "name": "kdecoration",
-    "project_path": "kde/workspace/kdecoration",
+    "project_path": "workspace/kdecoration",
     "repo_path": "plasma/kdecoration"
   },
   "kdecoration-viewer": {
     "description": "Application that allows to preview a KDecoration plugin",
     "name": "kdecoration-viewer",
-    "project_path": "playground/base/kdecoration-viewer",
+    "project_path": "base/kdecoration-viewer",
     "repo_path": "sdk/kdecoration-viewer"
   },
   "kded": {
@@ -1964,7 +1982,7 @@
   "kdeedu-data": {
     "description": "Shared icons, artwork and data files for educational applications",
     "name": "kdeedu-data",
-    "project_path": "kde/kdeedu/kdeedu-data",
+    "project_path": "kdeedu/kdeedu-data",
     "repo_path": "education/kdeedu-data"
   },
   "kdeexamples": {
@@ -1982,7 +2000,7 @@
   "kdegraphics-mobipocket": {
     "description": "A collection of plugins to handle mobipocket files",
     "name": "kdegraphics-mobipocket",
-    "project_path": "kde/kdegraphics/kdegraphics-mobipocket",
+    "project_path": "kdegraphics/kdegraphics-mobipocket",
     "repo_path": "graphics/kdegraphics-mobipocket"
   },
   "kdegraphics-strigi-analyzer": {
@@ -1994,7 +2012,7 @@
   "kdegraphics-thumbnailers": {
     "description": "Thumbnailers for various graphics file formats",
     "name": "kdegraphics-thumbnailers",
-    "project_path": "kde/kdegraphics/kdegraphics-thumbnailers",
+    "project_path": "kdegraphics/kdegraphics-thumbnailers",
     "repo_path": "graphics/kdegraphics-thumbnailers"
   },
   "kdelibs": {
@@ -2012,7 +2030,7 @@
   "kdenetwork-filesharing": {
     "description": "Samba file sharing plugin for file properties",
     "name": "kdenetwork-filesharing",
-    "project_path": "kde/kdenetwork/kdenetwork-filesharing",
+    "project_path": "kdenetwork/kdenetwork-filesharing",
     "repo_path": "network/kdenetwork-filesharing"
   },
   "kdenetwork-strigi-analyzers": {
@@ -2024,19 +2042,19 @@
   "kdenlive": {
     "description": "Free and open source video editor, based on MLT Framework and KDE Frameworks",
     "name": "kdenlive",
-    "project_path": "kde/kdemultimedia/kdenlive",
+    "project_path": "kdemultimedia/kdenlive",
     "repo_path": "multimedia/kdenlive"
   },
   "kdenlive-opentimelineio": {
     "description": "OpenTimelineIO Adapter for Kdenlive",
     "name": "kdenlive-opentimelineio",
-    "project_path": "playground/multimedia/kdenlive-opentimelineio",
+    "project_path": "multimedia/kdenlive-opentimelineio",
     "repo_path": "multimedia/kdenlive-opentimelineio"
   },
   "kdenlive-test-suite": {
     "description": "Tooling, samples and other materials needed for testing Kdenlive functionality",
     "name": "kdenlive-test-suite",
-    "project_path": "playground/multimedia/kdenlive-test-suite",
+    "project_path": "multimedia/kdenlive-test-suite",
     "repo_path": "multimedia/kdenlive-test-suite"
   },
   "kdepim": {
@@ -2048,25 +2066,25 @@
   "kdepim-addons": {
     "description": "Add-ons for KDE PIM apps (KMail, KAddressBook etc.)",
     "name": "kdepim-addons",
-    "project_path": "kde/pim/kdepim-addons",
+    "project_path": "pim/kdepim-addons",
     "repo_path": "pim/kdepim-addons"
   },
   "kdepim-apps-libs": {
     "description": "This module contains mail-related libraries",
     "name": "kdepim-apps-libs",
-    "project_path": "kde/pim/kdepim-apps-libs",
+    "project_path": "pim/kdepim-apps-libs",
     "repo_path": "pim/kdepim-apps-libs"
   },
   "kdepim-docker": {
     "description": "Docker image for easy KDE PIM development",
     "name": "kdepim-docker",
-    "project_path": "playground/pim/kdepim-docker",
+    "project_path": "pim/kdepim-docker",
     "repo_path": "pim/kdepim-docker"
   },
   "kdepim-runtime": {
     "description": "Akonadi agents and resources",
     "name": "kdepim-runtime",
-    "project_path": "kde/pim/kdepim-runtime",
+    "project_path": "pim/kdepim-runtime",
     "repo_path": "pim/kdepim-runtime"
   },
   "kdepimlibs": {
@@ -2078,19 +2096,19 @@
   "kdeplasma-addons": {
     "description": "All kind of add-ons to improve your Plasma experience",
     "name": "kdeplasma-addons",
-    "project_path": "kde/workspace/kdeplasma-addons",
+    "project_path": "workspace/kdeplasma-addons",
     "repo_path": "plasma/kdeplasma-addons"
   },
   "kdesdk-devenv-dependencies": {
     "description": "Describes modules useful for development of KDE applications and Plasma",
     "name": "kdesdk-devenv-dependencies",
-    "project_path": "playground/packaging/kdesdk-devenv-dependencies",
+    "project_path": "packaging/kdesdk-devenv-dependencies",
     "repo_path": "packaging/kdesdk-devenv-dependencies"
   },
   "kdesdk-kio": {
     "description": "KIO workers useful for software development",
     "name": "kdesdk-kio",
-    "project_path": "kde/kdesdk/kdesdk-kio",
+    "project_path": "kdesdk/kdesdk-kio",
     "repo_path": "sdk/kdesdk-kio"
   },
   "kdesdk-strigi-analyzers": {
@@ -2102,7 +2120,7 @@
   "kdesdk-thumbnailers": {
     "description": "Plugins for the thumbnailing system",
     "name": "kdesdk-thumbnailers",
-    "project_path": "kde/kdesdk/kdesdk-thumbnailers",
+    "project_path": "kdesdk/kdesdk-thumbnailers",
     "repo_path": "sdk/kdesdk-thumbnailers"
   },
   "kdesignerplugin": {
@@ -2114,7 +2132,7 @@
   "kdesrc-build": {
     "description": "Script to streamline setting up and maintaining KDE software development environment",
     "name": "kdesrc-build",
-    "project_path": "extragear/utils/kdesrc-build",
+    "project_path": "utils/kdesrc-build",
     "repo_path": "sdk/kdesrc-build"
   },
   "kdesu": {
@@ -2132,7 +2150,7 @@
   "kdesvn": {
     "description": "Subversion client by KDE",
     "name": "kdesvn",
-    "project_path": "extragear/sdk/kdesvn",
+    "project_path": "sdk/kdesvn",
     "repo_path": "sdk/kdesvn"
   },
   "kdev-cargo": {
@@ -2156,7 +2174,7 @@
   "kdev-control-flow-graph": {
     "description": "KDevelop plugin that visualizes data from static code analysis in graphs",
     "name": "kdev-control-flow-graph",
-    "project_path": "playground/devtools/plugins/kdev-control-flow-graph",
+    "project_path": "devtools/plugins/kdev-control-flow-graph",
     "repo_path": "kdevelop/kdev-control-flow-graph"
   },
   "kdev-cppcheck": {
@@ -2174,19 +2192,19 @@
   "kdev-css": {
     "description": "KDevelop plugin for CSS language support",
     "name": "kdev-css",
-    "project_path": "playground/devtools/plugins/kdev-css",
+    "project_path": "devtools/plugins/kdev-css",
     "repo_path": "kdevelop/kdev-css"
   },
   "kdev-embedded": {
     "description": "Plugin for KDevelop to support the development of embedded systems",
     "name": "kdev-embedded",
-    "project_path": "playground/devtools/plugins/kdev-embedded",
+    "project_path": "devtools/plugins/kdev-embedded",
     "repo_path": "kdevelop/kdev-embedded"
   },
   "kdev-executebrowser": {
     "description": "KDevelop plugin that starts a script in a web browser",
     "name": "kdev-executebrowser",
-    "project_path": "playground/devtools/plugins/kdev-executebrowser",
+    "project_path": "devtools/plugins/kdev-executebrowser",
     "repo_path": "kdevelop/kdev-executebrowser"
   },
   "kdev-go": {
@@ -2204,13 +2222,13 @@
   "kdev-krazy2": {
     "description": "A plugin for KDevelop to perform Krazy2 analysis",
     "name": "kdev-krazy2",
-    "project_path": "playground/devtools/plugins/kdev-krazy2",
+    "project_path": "devtools/plugins/kdev-krazy2",
     "repo_path": "kdevelop/kdev-krazy2"
   },
   "kdev-mercurial": {
     "description": "Mercurial support plugin for KDevelop",
     "name": "kdev-mercurial",
-    "project_path": "playground/devtools/plugins/kdev-mercurial",
+    "project_path": "devtools/plugins/kdev-mercurial",
     "repo_path": "kdevelop/kdev-mercurial"
   },
   "kdev-perforce": {
@@ -2222,7 +2240,7 @@
   "kdev-php": {
     "description": "PHP Language Plugin for KDevelop",
     "name": "kdev-php",
-    "project_path": "extragear/kdevelop/plugins/kdev-php",
+    "project_path": "kdevelop/plugins/kdev-php",
     "repo_path": "kdevelop/kdev-php"
   },
   "kdev-php-docs": {
@@ -2240,7 +2258,7 @@
   "kdev-python": {
     "description": "KDevelop Python language support",
     "name": "kdev-python",
-    "project_path": "extragear/kdevelop/plugins/kdev-python",
+    "project_path": "kdevelop/plugins/kdev-python",
     "repo_path": "kdevelop/kdev-python"
   },
   "kdev-qmake": {
@@ -2258,7 +2276,7 @@
   "kdev-ruby": {
     "description": "KDevelop plugin which provides Ruby language support",
     "name": "kdev-ruby",
-    "project_path": "playground/devtools/plugins/kdev-ruby",
+    "project_path": "devtools/plugins/kdev-ruby",
     "repo_path": "kdevelop/kdev-ruby"
   },
   "kdev-rust": {
@@ -2276,19 +2294,19 @@
   "kdev-upload": {
     "description": "KDevelop plugin for uploading files to a remote server",
     "name": "kdev-upload",
-    "project_path": "playground/devtools/plugins/kdev-upload",
+    "project_path": "devtools/plugins/kdev-upload",
     "repo_path": "kdevelop/kdev-upload"
   },
   "kdev-valgrind": {
     "description": "Plugin offering a full integration of the Valgrind suite into KDevelop",
     "name": "kdev-valgrind",
-    "project_path": "playground/devtools/plugins/kdev-valgrind",
+    "project_path": "devtools/plugins/kdev-valgrind",
     "repo_path": "kdevelop/kdev-valgrind"
   },
   "kdev-verapp": {
     "description": "Verapp support plugin for KDevelop",
     "name": "kdev-verapp",
-    "project_path": "playground/devtools/plugins/kdev-verapp",
+    "project_path": "devtools/plugins/kdev-verapp",
     "repo_path": "kdevelop/kdev-verapp"
   },
   "kdev-www": {
@@ -2300,7 +2318,7 @@
   "kdev-xdebug": {
     "description": "KDevelop debugger plugin for PHP using XDebug",
     "name": "kdev-xdebug",
-    "project_path": "playground/devtools/plugins/kdev-xdebug",
+    "project_path": "devtools/plugins/kdev-xdebug",
     "repo_path": "kdevelop/kdev-xdebug"
   },
   "kdev-xml": {
@@ -2318,13 +2336,13 @@
   "kdevelop": {
     "description": "Cross-platform IDE for C, C++, Python, QML/JavaScript and PHP",
     "name": "kdevelop",
-    "project_path": "extragear/kdevelop/kdevelop",
+    "project_path": "kdevelop/kdevelop",
     "repo_path": "kdevelop/kdevelop"
   },
   "kdevelop-pg-qt": {
     "description": "KDevelop Parser Generator, used in the PHP language plugin and others",
     "name": "kdevelop-pg-qt",
-    "project_path": "extragear/kdevelop/utilities/kdevelop-pg-qt",
+    "project_path": "kdevelop/utilities/kdevelop-pg-qt",
     "repo_path": "kdevelop/kdevelop-pg-qt"
   },
   "kdevplatform": {
@@ -2360,7 +2378,7 @@
   "kdf": {
     "description": "Displays available storage devices and information about their usage",
     "name": "kdf",
-    "project_path": "kde/kdeutils/kdf",
+    "project_path": "kdeutils/kdf",
     "repo_path": "utilities/kdf"
   },
   "kdgantt2": {
@@ -2372,31 +2390,31 @@
   "kdiagram": {
     "description": "Powerful libraries (KChart, KGantt) for creating business diagrams",
     "name": "kdiagram",
-    "project_path": "extragear/graphics/kdiagram",
+    "project_path": "graphics/kdiagram",
     "repo_path": "graphics/kdiagram"
   },
   "kdialog": {
     "description": "Tool to show nice dialog boxes from shell scripts",
     "name": "kdialog",
-    "project_path": "kde/applications/kdialog",
+    "project_path": "applications/kdialog",
     "repo_path": "utilities/kdialog"
   },
   "kdiamond": {
     "description": "KDiamond is a single player puzzle game",
     "name": "kdiamond",
-    "project_path": "kde/kdegames/kdiamond",
+    "project_path": "kdegames/kdiamond",
     "repo_path": "games/kdiamond"
   },
   "kdiff3": {
     "description": "Utility for comparing and merging files and directories",
     "name": "kdiff3",
-    "project_path": "extragear/utils/kdiff3",
+    "project_path": "utils/kdiff3",
     "repo_path": "sdk/kdiff3"
   },
   "kdisksutilities": {
     "description": "Disks management utilities",
     "name": "kdisksutilities",
-    "project_path": "playground/sysadmin/kdisksutilities",
+    "project_path": "sysadmin/kdisksutilities",
     "repo_path": "system/kdisksutilities"
   },
   "kdnssd": {
@@ -2414,11 +2432,11 @@
   "kdocumentstore": {
     "description": "Library to store QVariants and QVariantMaps",
     "name": "kdocumentstore",
-    "project_path": "playground/libs/kdocumentstore",
+    "project_path": "libs/kdocumentstore",
     "repo_path": "libraries/kdocumentstore"
   },
   "kdots": {
-    "description": "KDots is the simple implementation of the game of dots written with Qt Toolkit and KDELibs.\n\nThe purpose of Dots game is to catch your opponent's dots by placing your dots on the game board where the lines cross.",
+    "description": "Game to catch your opponent's dots by placing your dots on the game board where the lines cross",
     "name": "kdots",
     "project_path": "unmaintained/kdots",
     "repo_path": "unmaintained/kdots"
@@ -2432,19 +2450,19 @@
   "kdsoap-ws-discovery-client": {
     "description": "Library for finding WS-Discovery devices in the network using Qt5 and KDSoap.",
     "name": "kdsoap-ws-discovery-client",
-    "project_path": "playground/libs/kdsoap-ws-discovery-client",
+    "project_path": "libs/kdsoap-ws-discovery-client",
     "repo_path": "libraries/kdsoap-ws-discovery-client"
   },
   "kecolab": {
     "description": "Measuring Energy Usage Remotely with Online Portal",
     "name": "kecolab",
-    "project_path": "playground/sdk/kecolab",
+    "project_path": "sdk/kecolab",
     "repo_path": "sdk/kecolab"
   },
   "keditbookmarks": {
     "description": "Bookmarks editor",
     "name": "keditbookmarks",
-    "project_path": "kde/applications/keditbookmarks",
+    "project_path": "applications/keditbookmarks",
     "repo_path": "utilities/keditbookmarks"
   },
   "kemoticons": {
@@ -2456,7 +2474,7 @@
   "keurocalc": {
     "description": "Utility to handle currency conversions between European currencies",
     "name": "keurocalc",
-    "project_path": "extragear/utils/keurocalc",
+    "project_path": "utils/keurocalc",
     "repo_path": "utilities/keurocalc"
   },
   "kexi": {
@@ -2468,7 +2486,7 @@
   "keysmith": {
     "description": "OTP client for Plasma Mobile and Desktop",
     "name": "keysmith",
-    "project_path": "extragear/utils/keysmith",
+    "project_path": "utils/keysmith",
     "repo_path": "utilities/keysmith"
   },
   "kf5book": {
@@ -2492,23 +2510,23 @@
   "kfind": {
     "description": "File search utility by KDE",
     "name": "kfind",
-    "project_path": "kde/applications/kfind",
+    "project_path": "applications/kfind",
     "repo_path": "utilities/kfind"
   },
   "kfloppy": {
     "description": "Graphical utility to format 3.5\" and 5.25\" floppy disks",
     "name": "kfloppy",
-    "project_path": "kde/kdeutils/kfloppy",
+    "project_path": "kdeutils/kfloppy",
     "repo_path": "utilities/kfloppy"
   },
   "kfourinline": {
     "description": "KFourInLine is a four-in-a-row game",
     "name": "kfourinline",
-    "project_path": "kde/kdegames/kfourinline",
+    "project_path": "kdegames/kfourinline",
     "repo_path": "games/kfourinline"
   },
   "kfritz": {
-    "description": "A KDE call monitor and frontend for users of AVMs Fritz!Box routers.\n\nYou can download source-tarballs from github, see below.",
+    "description": "A KDE call monitor and frontend for users of AVMs Fritz!Box routers",
     "name": "kfritz",
     "project_path": "unmaintained/kfritz",
     "repo_path": "unmaintained/kfritz"
@@ -2516,25 +2534,25 @@
   "kgamma": {
     "description": "Adjust your monitor's gamma settings",
     "name": "kgamma",
-    "project_path": "kde/workspace/kgamma",
+    "project_path": "workspace/kgamma",
     "repo_path": "plasma/kgamma"
   },
   "kgeography": {
     "description": "Geography Trainer",
     "name": "kgeography",
-    "project_path": "kde/kdeedu/kgeography",
+    "project_path": "kdeedu/kgeography",
     "repo_path": "education/kgeography"
   },
   "kgeotag": {
     "description": "Photo geotagging program",
     "name": "kgeotag",
-    "project_path": "extragear/graphics/kgeotag",
+    "project_path": "graphics/kgeotag",
     "repo_path": "graphics/kgeotag"
   },
   "kget": {
     "description": "Download Manager",
     "name": "kget",
-    "project_path": "kde/kdenetwork/kget",
+    "project_path": "kdenetwork/kget",
     "repo_path": "network/kget"
   },
   "kglobalaccel": {
@@ -2546,25 +2564,25 @@
   "kglobalacceld": {
     "description": "Daemon providing Global Keyboard Shortcut (Accelerator) functionality",
     "name": "kglobalacceld",
-    "project_path": "playground/base/kglobalacceld",
+    "project_path": "base/kglobalacceld",
     "repo_path": "plasma/kglobalacceld"
   },
   "kgoldrunner": {
     "description": "KGoldrunner is a game of action and puzzle solving",
     "name": "kgoldrunner",
-    "project_path": "kde/kdegames/kgoldrunner",
+    "project_path": "kdegames/kgoldrunner",
     "repo_path": "games/kgoldrunner"
   },
   "kgpg": {
     "description": "Simple interface for GnuPG, a powerful encryption utility",
     "name": "kgpg",
-    "project_path": "kde/kdeutils/kgpg",
+    "project_path": "kdeutils/kgpg",
     "repo_path": "utilities/kgpg"
   },
   "kgraphviewer": {
     "description": "GraphViz dot graph viewer",
     "name": "kgraphviewer",
-    "project_path": "extragear/graphics/kgraphviewer",
+    "project_path": "graphics/kgraphviewer",
     "repo_path": "graphics/kgraphviewer"
   },
   "kguiaddons": {
@@ -2576,25 +2594,25 @@
   "khangman": {
     "description": "A hangman game",
     "name": "khangman",
-    "project_path": "kde/kdeedu/khangman",
+    "project_path": "kdeedu/khangman",
     "repo_path": "education/khangman"
   },
   "khealthcertificate": {
     "description": "Handling of digital vaccination, test and recovery certificates.",
     "name": "khealthcertificate",
-    "project_path": "extragear/pim/khealthcertificate",
+    "project_path": "pim/khealthcertificate",
     "repo_path": "pim/khealthcertificate"
   },
   "khelpcenter": {
     "description": "Software documentation viewer",
     "name": "khelpcenter",
-    "project_path": "kde/applications/khelpcenter",
+    "project_path": "applications/khelpcenter",
     "repo_path": "system/khelpcenter"
   },
   "khipu": {
     "description": "Advanced mathematical function plotter",
     "name": "khipu",
-    "project_path": "playground/edu/khipu",
+    "project_path": "edu/khipu",
     "repo_path": "education/khipu"
   },
   "kholidays": {
@@ -2606,7 +2624,7 @@
   "khotkeys": {
     "description": "Trigger actions when certain keys are pressed",
     "name": "khotkeys",
-    "project_path": "kde/workspace/khotkeys",
+    "project_path": "workspace/khotkeys",
     "repo_path": "plasma/khotkeys"
   },
   "khtml": {
@@ -2630,13 +2648,13 @@
   "kid3": {
     "description": "Efficient audio tagger that supports a large variety of file formats",
     "name": "kid3",
-    "project_path": "extragear/multimedia/kid3",
+    "project_path": "multimedia/kid3",
     "repo_path": "multimedia/kid3"
   },
   "kidentitymanagement": {
     "description": "Library to assist in handling user identities",
     "name": "kidentitymanagement",
-    "project_path": "kde/pim/kidentitymanagement",
+    "project_path": "pim/kidentitymanagement",
     "repo_path": "pim/kidentitymanagement"
   },
   "kidletime": {
@@ -2648,7 +2666,7 @@
   "kig": {
     "description": "Interactive Geometry",
     "name": "kig",
-    "project_path": "kde/kdeedu/kig",
+    "project_path": "kdeedu/kig",
     "repo_path": "education/kig"
   },
   "kig-data": {
@@ -2660,25 +2678,25 @@
   "kigo": {
     "description": "Kigo is an open-source implementation of the popular Go game",
     "name": "kigo",
-    "project_path": "kde/kdegames/kigo",
+    "project_path": "kdegames/kigo",
     "repo_path": "games/kigo"
   },
   "kije": {
     "description": "QtQuick library with widgets for desktop-oriented QtQuick applications.",
     "name": "kije",
-    "project_path": "playground/libs/kije",
+    "project_path": "libs/kije",
     "repo_path": "libraries/kije"
   },
   "kile": {
     "description": "Integrated LaTeX Editing Environment",
     "name": "kile",
-    "project_path": "extragear/office/kile",
+    "project_path": "office/kile",
     "repo_path": "office/kile"
   },
   "killbots": {
     "description": "Killbots is a simple game of evading killer robots",
     "name": "killbots",
-    "project_path": "kde/kdegames/killbots",
+    "project_path": "kdegames/killbots",
     "repo_path": "games/killbots"
   },
   "kimageformats": {
@@ -2690,25 +2708,25 @@
   "kimagemapeditor": {
     "description": "Generator of HTML image maps",
     "name": "kimagemapeditor",
-    "project_path": "kde/kdewebdev/kimagemapeditor",
+    "project_path": "kdewebdev/kimagemapeditor",
     "repo_path": "graphics/kimagemapeditor"
   },
   "kimap": {
     "description": "Library to assist working with IMAP servers",
     "name": "kimap",
-    "project_path": "kde/pim/kimap",
+    "project_path": "pim/kimap",
     "repo_path": "pim/kimap"
   },
   "kimap2": {
     "description": "Next-generation IMAP library",
     "name": "kimap2",
-    "project_path": "playground/pim/kimap2",
+    "project_path": "pim/kimap2",
     "repo_path": "pim/kimap2"
   },
   "kimono": {
     "description": ".NET/Mono bindings for the KDE libraries.",
     "name": "kimono",
-    "project_path": "kde/kdebindings/csharp/kimono",
+    "project_path": "kdebindings/csharp/kimono",
     "repo_path": "unmaintained/kimono"
   },
   "kimtoy": {
@@ -2720,7 +2738,7 @@
   "kinfocenter": {
     "description": "View information about your computer's hardware",
     "name": "kinfocenter",
-    "project_path": "kde/workspace/kinfocenter",
+    "project_path": "workspace/kinfocenter",
     "repo_path": "plasma/kinfocenter"
   },
   "kinit": {
@@ -2738,31 +2756,31 @@
   "kio-admin": {
     "description": "Manage files as administrator using the admin:// KIO protocol.",
     "name": "kio-admin",
-    "project_path": "extragear/sysadmin/kio-admin",
+    "project_path": "sysadmin/kio-admin",
     "repo_path": "system/kio-admin"
   },
   "kio-extras": {
     "description": "Additional components to increase the functionality of KIO",
     "name": "kio-extras",
-    "project_path": "kde/kdenetwork/kio-extras",
+    "project_path": "kdenetwork/kio-extras",
     "repo_path": "network/kio-extras"
   },
   "kio-fuse": {
     "description": "FUSE Interface for KIO",
     "name": "kio-fuse",
-    "project_path": "extragear/base/kio-fuse",
+    "project_path": "base/kio-fuse",
     "repo_path": "system/kio-fuse"
   },
   "kio-gdrive": {
     "description": "KIO Worker to access Google Drive",
     "name": "kio-gdrive",
-    "project_path": "kde/kdenetwork/kio-gdrive",
+    "project_path": "kdenetwork/kio-gdrive",
     "repo_path": "network/kio-gdrive"
   },
   "kio-gopher": {
     "description": "Gopher KIO Slave",
     "name": "kio-gopher",
-    "project_path": "extragear/network/kio-gopher",
+    "project_path": "network/kio-gopher",
     "repo_path": "network/kio-gopher"
   },
   "kio-mtp": {
@@ -2774,31 +2792,31 @@
   "kio-s3": {
     "description": "KIO interface for Amazon Web Services S3 storage",
     "name": "kio-s3",
-    "project_path": "extragear/network/kio-s3",
+    "project_path": "network/kio-s3",
     "repo_path": "network/kio-s3"
   },
   "kio-stash": {
     "description": "Virtual folder to simplify file selection in non-contiguous folder trees",
     "name": "kio-stash",
-    "project_path": "extragear/utils/kio-stash",
+    "project_path": "utils/kio-stash",
     "repo_path": "utilities/kio-stash"
   },
   "kio-upnp-ms": {
     "description": "KIO Slave for UPnP MediaServer devices",
     "name": "kio-upnp-ms",
-    "project_path": "playground/base/kio-upnp-ms",
+    "project_path": "base/kio-upnp-ms",
     "repo_path": "network/kio-upnp-ms"
   },
   "kio-zeroconf": {
     "description": "KIO worker to discover file systems by DNS-SD (zeroconf)",
     "name": "kio-zeroconf",
-    "project_path": "kde/kdenetwork/kio-zeroconf",
+    "project_path": "kdenetwork/kio-zeroconf",
     "repo_path": "network/kio-zeroconf"
   },
   "kipi-plugins": {
     "description": "Plugins extending KDE graphics apps, e.g. with import/export capabilities",
     "name": "kipi-plugins",
-    "project_path": "kde/kdegraphics/kipi-plugins",
+    "project_path": "kdegraphics/kipi-plugins",
     "repo_path": "graphics/kipi-plugins"
   },
   "kirigami": {
@@ -2810,31 +2828,31 @@
   "kirigami-addons": {
     "description": "Add-ons for the Kirigami framework",
     "name": "kirigami-addons",
-    "project_path": "extragear/libs/kirigami-addons",
+    "project_path": "libs/kirigami-addons",
     "repo_path": "libraries/kirigami-addons"
   },
   "kirigami-gallery": {
     "description": "Kirigami component gallery application",
     "name": "kirigami-gallery",
-    "project_path": "kde/kdesdk/kirigami-gallery",
+    "project_path": "kdesdk/kirigami-gallery",
     "repo_path": "sdk/kirigami-gallery"
   },
   "kiriki": {
     "description": "Kiriki is an addictive and fun dice game",
     "name": "kiriki",
-    "project_path": "kde/kdegames/kiriki",
+    "project_path": "kdegames/kiriki",
     "repo_path": "games/kiriki"
   },
   "kirogi": {
     "description": "Ground control application for drones",
     "name": "kirogi",
-    "project_path": "playground/base/kirogi",
+    "project_path": "base/kirogi",
     "repo_path": "utilities/kirogi"
   },
   "kiss": {
     "description": "KDE Initial System Setup",
     "name": "kiss",
-    "project_path": "playground/system/kiss",
+    "project_path": "system/kiss",
     "repo_path": "system/kiss"
   },
   "kitemmodels": {
@@ -2852,19 +2870,19 @@
   "kiten": {
     "description": "Japanese Reference/Study Tool",
     "name": "kiten",
-    "project_path": "kde/kdeedu/kiten",
+    "project_path": "kdeedu/kiten",
     "repo_path": "education/kiten"
   },
   "kitinerary": {
     "description": "Data Model and Extraction System for Travel Reservation information",
     "name": "kitinerary",
-    "project_path": "kde/pim/kitinerary",
+    "project_path": "pim/kitinerary",
     "repo_path": "pim/kitinerary"
   },
   "kitinerary-workbench": {
     "description": "KItinerary Test and Development Tool",
     "name": "kitinerary-workbench",
-    "project_path": "playground/pim/kitinerary-workbench",
+    "project_path": "pim/kitinerary-workbench",
     "repo_path": "pim/kitinerary-workbench"
   },
   "kjobwidgets": {
@@ -2876,13 +2894,13 @@
   "kjots": {
     "description": "Note taking application using Akonadi",
     "name": "kjots",
-    "project_path": "playground/pim/kjots",
+    "project_path": "pim/kjots",
     "repo_path": "pim/kjots"
   },
   "kjournald": {
     "description": "Framework for interacting with systemd-journald",
     "name": "kjournald",
-    "project_path": "kde/applications/kjournald",
+    "project_path": "applications/kjournald",
     "repo_path": "system/kjournald"
   },
   "kjs": {
@@ -2900,49 +2918,49 @@
   "kjumpingcube": {
     "description": "KJumpingCube is a simple tactical game",
     "name": "kjumpingcube",
-    "project_path": "kde/kdegames/kjumpingcube",
+    "project_path": "kdegames/kjumpingcube",
     "repo_path": "games/kjumpingcube"
   },
   "kldap": {
     "description": "Library to assist working with LDAP directories",
     "name": "kldap",
-    "project_path": "kde/pim/kldap",
+    "project_path": "pim/kldap",
     "repo_path": "pim/kldap"
   },
   "kleopatra": {
     "description": "Certificate manager and GUI for OpenPGP and CMS cryptography",
     "name": "kleopatra",
-    "project_path": "kde/pim/kleopatra",
+    "project_path": "pim/kleopatra",
     "repo_path": "pim/kleopatra"
   },
   "klettres": {
     "description": "Learn The Alphabet",
     "name": "klettres",
-    "project_path": "kde/kdeedu/klettres",
+    "project_path": "kdeedu/klettres",
     "repo_path": "education/klettres"
   },
   "klevernotes": {
     "description": "A note-taking and management application using markdown.",
     "name": "klevernotes",
-    "project_path": "extragear/office/klevernotes",
+    "project_path": "office/klevernotes",
     "repo_path": "office/klevernotes"
   },
   "klickety": {
     "description": "Klickety is an adaptation of the Clickomania game",
     "name": "klickety",
-    "project_path": "kde/kdegames/klickety",
+    "project_path": "kdegames/klickety",
     "repo_path": "games/klickety"
   },
   "klimbgrades": {
     "description": "Conversion utility for the difficulty rating of rock climbs",
     "name": "klimbgrades",
-    "project_path": "playground/utils/klimbgrades",
+    "project_path": "utils/klimbgrades",
     "repo_path": "utilities/klimbgrades"
   },
   "klines": {
     "description": "KLines is a simple but highly addictive, one player game",
     "name": "klines",
-    "project_path": "kde/kdegames/klines",
+    "project_path": "kdegames/klines",
     "repo_path": "games/klines"
   },
   "klinkstatus": {
@@ -2954,49 +2972,49 @@
   "klook": {
     "description": "Quick file content preview application with Dolphin integration",
     "name": "klook",
-    "project_path": "playground/base/klook",
+    "project_path": "base/klook",
     "repo_path": "graphics/klook"
   },
   "kmag": {
     "description": "Screen magnifier",
     "name": "kmag",
-    "project_path": "kde/kdeaccessibility/kmag",
+    "project_path": "kdeaccessibility/kmag",
     "repo_path": "accessibility/kmag"
   },
   "kmahjongg": {
     "description": "KMahjongg is a tile matching game for one or two players",
     "name": "kmahjongg",
-    "project_path": "kde/kdegames/kmahjongg",
+    "project_path": "kdegames/kmahjongg",
     "repo_path": "games/kmahjongg"
   },
   "kmail": {
     "description": "State-of-the-art feature-rich email client that supports many protocols",
     "name": "kmail",
-    "project_path": "kde/pim/kmail",
+    "project_path": "pim/kmail",
     "repo_path": "pim/kmail"
   },
   "kmail-account-wizard": {
     "description": "Application which assists you with the configuration of accounts in KMail",
     "name": "kmail-account-wizard",
-    "project_path": "kde/pim/kmail-account-wizard",
+    "project_path": "pim/kmail-account-wizard",
     "repo_path": "pim/kmail-account-wizard"
   },
   "kmailtransport": {
     "description": "Library, KCM and KDED module to manage mail transport",
     "name": "kmailtransport",
-    "project_path": "kde/pim/kmailtransport",
+    "project_path": "pim/kmailtransport",
     "repo_path": "pim/kmailtransport"
   },
   "kmarkdownwebview": {
     "description": "KPart for rendering Markdown content",
     "name": "kmarkdownwebview",
-    "project_path": "extragear/utils/kmarkdownwebview",
+    "project_path": "utils/kmarkdownwebview",
     "repo_path": "utilities/kmarkdownwebview"
   },
   "kmbox": {
     "description": "Library for working with MBox format files",
     "name": "kmbox",
-    "project_path": "kde/pim/kmbox",
+    "project_path": "pim/kmbox",
     "repo_path": "pim/kmbox"
   },
   "kmediaplayer": {
@@ -3008,73 +3026,73 @@
   "kmenuedit": {
     "description": "Menu Editor for Plasma Workspaces",
     "name": "kmenuedit",
-    "project_path": "kde/workspace/kmenuedit",
+    "project_path": "workspace/kmenuedit",
     "repo_path": "plasma/kmenuedit"
   },
   "kmime": {
     "description": "Library to assist handling MIME data",
     "name": "kmime",
-    "project_path": "kde/pim/kmime",
+    "project_path": "pim/kmime",
     "repo_path": "pim/kmime"
   },
   "kmines": {
     "description": "KMines is the classic Minesweeper game",
     "name": "kmines",
-    "project_path": "kde/kdegames/kmines",
+    "project_path": "kdegames/kmines",
     "repo_path": "games/kmines"
   },
   "kmix": {
     "description": "Volume control program",
     "name": "kmix",
-    "project_path": "kde/kdemultimedia/kmix",
+    "project_path": "kdemultimedia/kmix",
     "repo_path": "multimedia/kmix"
   },
   "kmoretools": {
     "description": "Support for downloading application assets from the network",
     "name": "kmoretools",
-    "project_path": "playground/libs/kmoretools",
+    "project_path": "libs/kmoretools",
     "repo_path": "libraries/kmoretools"
   },
   "kmousetool": {
     "description": "Program that clicks the mouse for you",
     "name": "kmousetool",
-    "project_path": "kde/kdeaccessibility/kmousetool",
+    "project_path": "kdeaccessibility/kmousetool",
     "repo_path": "accessibility/kmousetool"
   },
   "kmouth": {
     "description": "Type-and-say front end for speech synthesizers",
     "name": "kmouth",
-    "project_path": "kde/kdeaccessibility/kmouth",
+    "project_path": "kdeaccessibility/kmouth",
     "repo_path": "accessibility/kmouth"
   },
   "kmplayer": {
     "description": "KPart-based video player plugin",
     "name": "kmplayer",
-    "project_path": "extragear/multimedia/kmplayer",
+    "project_path": "multimedia/kmplayer",
     "repo_path": "multimedia/kmplayer"
   },
   "kmplot": {
     "description": "Mathematical Function Plotter",
     "name": "kmplot",
-    "project_path": "kde/kdeedu/kmplot",
+    "project_path": "kdeedu/kmplot",
     "repo_path": "education/kmplot"
   },
   "kmuddy": {
     "description": "A MUD (Multi-User Dungeon) client by KDE",
     "name": "kmuddy",
-    "project_path": "playground/games/kmuddy",
+    "project_path": "games/kmuddy",
     "repo_path": "games/kmuddy"
   },
   "kmymoney": {
     "description": "Personal finance manager",
     "name": "kmymoney",
-    "project_path": "extragear/office/kmymoney",
+    "project_path": "office/kmymoney",
     "repo_path": "office/kmymoney"
   },
   "knavalbattle": {
     "description": "Naval Battle is a ship sinking game",
     "name": "knavalbattle",
-    "project_path": "kde/kdegames/knavalbattle",
+    "project_path": "kdegames/knavalbattle",
     "repo_path": "games/knavalbattle"
   },
   "knemo": {
@@ -3086,7 +3104,7 @@
   "knetwalk": {
     "description": "KNetWalk: connect all the terminals to the server, in as few turns as possible",
     "name": "knetwalk",
-    "project_path": "kde/kdegames/knetwalk",
+    "project_path": "kdegames/knetwalk",
     "repo_path": "games/knetwalk"
   },
   "knewstuff": {
@@ -3098,19 +3116,19 @@
   "knights": {
     "description": "Chess board program.",
     "name": "knights",
-    "project_path": "kde/kdegames/knights",
+    "project_path": "kdegames/knights",
     "repo_path": "games/knights"
   },
   "knipptasch": {
     "description": "Personal accounting application that aims to be the simplest for basic use",
     "name": "knipptasch",
-    "project_path": "playground/office/knipptasch",
+    "project_path": "office/knipptasch",
     "repo_path": "office/knipptasch"
   },
   "knotes": {
     "description": "Note-taking application",
     "name": "knotes",
-    "project_path": "kde/pim/knotes",
+    "project_path": "pim/knotes",
     "repo_path": "pim/knotes"
   },
   "knotifications": {
@@ -3128,13 +3146,13 @@
   "kobjecttracking": {
     "description": "Library for tracking changes in QObject-based objects",
     "name": "kobjecttracking",
-    "project_path": "playground/sdk/kobjecttracking",
+    "project_path": "sdk/kobjecttracking",
     "repo_path": "sdk/kobjecttracking"
   },
   "kodaskanna": {
     "description": "A multi-format 1D/2D code scanner",
     "name": "kodaskanna",
-    "project_path": "playground/graphics/kodaskanna",
+    "project_path": "graphics/kodaskanna",
     "repo_path": "graphics/kodaskanna"
   },
   "koffice": {
@@ -3188,7 +3206,7 @@
   "koko": {
     "description": "Image gallery application",
     "name": "koko",
-    "project_path": "extragear/graphics/koko",
+    "project_path": "graphics/koko",
     "repo_path": "graphics/koko"
   },
   "kolena": {
@@ -3200,31 +3218,31 @@
   "kolf": {
     "description": "Kolf is a miniature golf game with 2d top-down view",
     "name": "kolf",
-    "project_path": "kde/kdegames/kolf",
+    "project_path": "kdegames/kolf",
     "repo_path": "games/kolf"
   },
   "kollision": {
     "description": "Kollision is a simple ball dodging game",
     "name": "kollision",
-    "project_path": "kde/kdegames/kollision",
+    "project_path": "kdegames/kollision",
     "repo_path": "games/kollision"
   },
   "kolor-manager": {
     "description": "Color management KCM using Oyranos CMS",
     "name": "kolor-manager",
-    "project_path": "extragear/graphics/kolor-manager",
+    "project_path": "graphics/kolor-manager",
     "repo_path": "graphics/kolor-manager"
   },
   "kolorfill": {
     "description": "Simple flood fill game",
     "name": "kolorfill",
-    "project_path": "playground/base/kolorfill",
+    "project_path": "base/kolorfill",
     "repo_path": "games/kolorfill"
   },
   "kolourpaint": {
     "description": "Easy-to-use paint program",
     "name": "kolourpaint",
-    "project_path": "kde/kdegraphics/kolourpaint",
+    "project_path": "kdegraphics/kolourpaint",
     "repo_path": "graphics/kolourpaint"
   },
   "kommander": {
@@ -3236,49 +3254,49 @@
   "kommit": {
     "description": "Graphical Git Client",
     "name": "kommit",
-    "project_path": "playground/sdk/kommit",
+    "project_path": "sdk/kommit",
     "repo_path": "sdk/kommit"
   },
   "kompare": {
     "description": "Graphical File Differences Tool",
     "name": "kompare",
-    "project_path": "kde/kdesdk/kompare",
+    "project_path": "kdesdk/kompare",
     "repo_path": "sdk/kompare"
   },
   "kongress": {
     "description": "Companion application for conferences",
     "name": "kongress",
-    "project_path": "extragear/utils/kongress",
+    "project_path": "utils/kongress",
     "repo_path": "utilities/kongress"
   },
   "konqueror": {
     "description": "Web browser and Swiss Army knife for any kind of file management and previewing",
     "name": "konqueror",
-    "project_path": "kde/applications/konqueror",
+    "project_path": "applications/konqueror",
     "repo_path": "network/konqueror"
   },
   "konquest": {
     "description": "Konquest is the KDE version of Gnu-Lactic",
     "name": "konquest",
-    "project_path": "kde/kdegames/konquest",
+    "project_path": "kdegames/konquest",
     "repo_path": "games/konquest"
   },
   "konsole": {
     "description": "Terminal emulator by KDE",
     "name": "konsole",
-    "project_path": "kde/applications/konsole",
+    "project_path": "applications/konsole",
     "repo_path": "utilities/konsole"
   },
   "kontact": {
     "description": "Container application to unify several major PIM applications",
     "name": "kontact",
-    "project_path": "kde/pim/kontact",
+    "project_path": "pim/kontact",
     "repo_path": "pim/kontact"
   },
   "kontactinterface": {
     "description": "Support libraries to assist integration with Kontact",
     "name": "kontactinterface",
-    "project_path": "kde/pim/kontactinterface",
+    "project_path": "pim/kontactinterface",
     "repo_path": "pim/kontactinterface"
   },
   "kontaminuti": {
@@ -3290,49 +3308,49 @@
   "kontrast": {
     "description": "Tool to check contrast for colors that allows verifying that your colors are correctly accessible",
     "name": "kontrast",
-    "project_path": "kde/kdeaccessibility/kontrast",
+    "project_path": "kdeaccessibility/kontrast",
     "repo_path": "accessibility/kontrast"
   },
   "konversation": {
     "description": "User-friendly and fully-featured IRC client",
     "name": "konversation",
-    "project_path": "kde/kdenetwork/konversation",
+    "project_path": "kdenetwork/konversation",
     "repo_path": "network/konversation"
   },
   "konvex": {
     "description": "3D Model Viewer",
     "name": "konvex",
-    "project_path": "playground/base/konvex",
+    "project_path": "base/konvex",
     "repo_path": "graphics/konvex"
   },
   "kooka": {
     "description": "Scanning application and libkscan library",
     "name": "kooka",
-    "project_path": "playground/graphics/kooka",
+    "project_path": "graphics/kooka",
     "repo_path": "graphics/kooka"
   },
   "kookbook": {
     "description": "Cookbook creator",
     "name": "kookbook",
-    "project_path": "playground/base/kookbook",
+    "project_path": "base/kookbook",
     "repo_path": "utilities/kookbook"
   },
   "kopeninghours": {
     "description": "Library for parsing and evaluating OSM opening hours expressions.",
     "name": "kopeninghours",
-    "project_path": "kde/pim/kopeninghours",
+    "project_path": "pim/kopeninghours",
     "repo_path": "libraries/kopeninghours"
   },
   "kopete": {
     "description": "Flexible multi-protocol instant messenger for personal and enterprise use",
     "name": "kopete",
-    "project_path": "kde/kdenetwork/kopete",
+    "project_path": "kdenetwork/kopete",
     "repo_path": "network/kopete"
   },
   "kopete-pimpresence": {
     "description": "PIM Presence Plugin for Kopete",
     "name": "kopete-pimpresence",
-    "project_path": "playground/network/kopete-pimpresence",
+    "project_path": "network/kopete-pimpresence",
     "repo_path": "unmaintained/kopete-pimpresence"
   },
   "kopete-protocol-telepathy": {
@@ -3380,19 +3398,19 @@
   "korganizer": {
     "description": "Organizational assistant, providing calendars and other similar functionality",
     "name": "korganizer",
-    "project_path": "kde/pim/korganizer",
+    "project_path": "pim/korganizer",
     "repo_path": "pim/korganizer"
   },
   "korundum": {
     "description": "Ruby bindings for libraries created by the KDE community.",
     "name": "korundum",
-    "project_path": "kde/kdebindings/ruby/korundum",
+    "project_path": "kdebindings/ruby/korundum",
     "repo_path": "unmaintained/korundum"
   },
   "kosmindoormap": {
     "description": "OSM multi-floor indoor map renderer",
     "name": "kosmindoormap",
-    "project_path": "kde/pim/kosmindoormap",
+    "project_path": "pim/kosmindoormap",
     "repo_path": "libraries/kosmindoormap"
   },
   "kpackage": {
@@ -3410,13 +3428,13 @@
   "kpaste": {
     "description": "command-line tool to paste to https://paste.kde.org",
     "name": "kpaste",
-    "project_path": "playground/utils/kpaste",
+    "project_path": "utils/kpaste",
     "repo_path": "unmaintained/kpaste"
   },
   "kpat": {
     "description": "KPatience offers a selection of solitaire card games",
     "name": "kpat",
-    "project_path": "kde/kdegames/kpat",
+    "project_path": "kdegames/kpat",
     "repo_path": "games/kpat"
   },
   "kpeg": {
@@ -3434,37 +3452,37 @@
   "kpeoplesink": {
     "description": "Expose Sink contacts to KPeople",
     "name": "kpeoplesink",
-    "project_path": "playground/pim/kpeoplesink",
+    "project_path": "pim/kpeoplesink",
     "repo_path": "pim/kpeoplesink"
   },
   "kpeoplevcard": {
     "description": "Expose VCard contacts to KPeople",
     "name": "kpeoplevcard",
-    "project_path": "kdereview/kpeoplevcard",
+    "project_path": "kpeoplevcard",
     "repo_path": "pim/kpeoplevcard"
   },
   "kphotoalbum": {
     "description": "Photo Album for easy organization of your images",
     "name": "kphotoalbum",
-    "project_path": "extragear/graphics/kphotoalbum",
+    "project_path": "graphics/kphotoalbum",
     "repo_path": "graphics/kphotoalbum"
   },
   "kpimtextedit": {
     "description": "Library that provides extended text editor for PIM applications",
     "name": "kpimtextedit",
-    "project_path": "kde/pim/kpimtextedit",
+    "project_path": "pim/kpimtextedit",
     "repo_path": "pim/kpimtextedit"
   },
   "kpipewire": {
     "description": "Components relating to Flatpak 'pipewire' use in Plasma.",
     "name": "kpipewire",
-    "project_path": "kde/workspace/kpipewire",
+    "project_path": "workspace/kpipewire",
     "repo_path": "plasma/kpipewire"
   },
   "kpkpass": {
     "description": "Apple Wallet Pass reader",
     "name": "kpkpass",
-    "project_path": "kde/pim/kpkpass",
+    "project_path": "pim/kpkpass",
     "repo_path": "pim/kpkpass"
   },
   "kplayer": {
@@ -3482,7 +3500,7 @@
   "kpmcore": {
     "description": "KDE Partition Manager core library",
     "name": "kpmcore",
-    "project_path": "kde/kdeadmin/kpmcore",
+    "project_path": "kdeadmin/kpmcore",
     "repo_path": "system/kpmcore"
   },
   "kppp": {
@@ -3500,7 +3518,7 @@
   "kproperty": {
     "description": "Property editing framework with an editor widget similar to Qt Designer",
     "name": "kproperty",
-    "project_path": "extragear/libs/kproperty",
+    "project_path": "libs/kproperty",
     "repo_path": "libraries/kproperty"
   },
   "kpty": {
@@ -3512,19 +3530,19 @@
   "kpublicalerts": {
     "description": "Public emergency and weather alert notification.",
     "name": "kpublicalerts",
-    "project_path": "playground/utils/kpublicalerts",
+    "project_path": "utils/kpublicalerts",
     "repo_path": "utilities/kpublicalerts"
   },
   "kpublictransport": {
     "description": "Library to assist with accessing public transport timetables and other data",
     "name": "kpublictransport",
-    "project_path": "kde/pim/kpublictransport",
+    "project_path": "pim/kpublictransport",
     "repo_path": "libraries/kpublictransport"
   },
   "kqtquickcharts": {
     "description": "QtQuick plugin to render beautiful and interactive charts",
     "name": "kqtquickcharts",
-    "project_path": "kde/kdeedu/kqtquickcharts",
+    "project_path": "kdeedu/kqtquickcharts",
     "repo_path": "libraries/kqtquickcharts"
   },
   "kquickcharts": {
@@ -3536,31 +3554,31 @@
   "kquickchatcomponents": {
     "description": "Set of chat components for QtQuick chat apps wishing to fit in with KDE's collection of chat apps",
     "name": "kquickchatcomponents",
-    "project_path": "kdereview/kquickchatcomponents",
+    "project_path": "kquickchatcomponents",
     "repo_path": "libraries/kquickchatcomponents"
   },
   "kquickimageeditor": {
     "description": "Image editing components",
     "name": "kquickimageeditor",
-    "project_path": "extragear/libs/kquickimageeditor",
+    "project_path": "libs/kquickimageeditor",
     "repo_path": "libraries/kquickimageeditor"
   },
   "kquickitemviews": {
     "description": "Qt Model compatibility layer for QML",
     "name": "kquickitemviews",
-    "project_path": "playground/libs/kquickitemviews",
+    "project_path": "libs/kquickitemviews",
     "repo_path": "libraries/kquickitemviews"
   },
   "krdc": {
     "description": "Remote Desktop Client",
     "name": "krdc",
-    "project_path": "kde/kdenetwork/krdc",
+    "project_path": "kdenetwork/krdc",
     "repo_path": "network/krdc"
   },
   "krdp": {
     "description": "Library and examples for creating an RDP server.",
     "name": "krdp",
-    "project_path": "kde/workspace/krdp",
+    "project_path": "workspace/krdp",
     "repo_path": "plasma/krdp"
   },
   "krecipes": {
@@ -3572,19 +3590,19 @@
   "krecorder": {
     "description": "Audio recorder for Plasma Mobile and other platforms",
     "name": "krecorder",
-    "project_path": "extragear/utils/krecorder",
+    "project_path": "utils/krecorder",
     "repo_path": "utilities/krecorder"
   },
   "kreenshot-editor": {
     "description": "Kreenshot Editor is a screenshot image editing application and shared library.",
     "name": "kreenshot-editor",
-    "project_path": "playground/graphics/kreenshot-editor",
+    "project_path": "graphics/kreenshot-editor",
     "repo_path": "unmaintained/kreenshot-editor"
   },
   "kregexpeditor": {
     "description": "GUI for creating and editing regular expressions",
     "name": "kregexpeditor",
-    "project_path": "playground/utils/kregexpeditor",
+    "project_path": "utils/kregexpeditor",
     "repo_path": "utilities/kregexpeditor"
   },
   "kremotecontrol": {
@@ -3596,97 +3614,97 @@
   "krename": {
     "description": "Utility to handle specialized file renames",
     "name": "krename",
-    "project_path": "extragear/utils/krename",
+    "project_path": "utils/krename",
     "repo_path": "utilities/krename"
   },
   "kreport": {
     "description": "Framework for creation and generation of reports in multiple formats",
     "name": "kreport",
-    "project_path": "extragear/libs/kreport",
+    "project_path": "libs/kreport",
     "repo_path": "libraries/kreport"
   },
   "kreversi": {
     "description": "KReversi is is a simple one player strategy game played against the computer",
     "name": "kreversi",
-    "project_path": "kde/kdegames/kreversi",
+    "project_path": "kdegames/kreversi",
     "repo_path": "games/kreversi"
   },
   "krfb": {
     "description": "Desktop Sharing",
     "name": "krfb",
-    "project_path": "kde/kdenetwork/krfb",
+    "project_path": "kdenetwork/krfb",
     "repo_path": "network/krfb"
   },
   "krita": {
     "description": "Krita is a free and open source cross-platform application that offers an end-to-end solution for creating digital art files from scratch built on the KDE and Qt frameworks.",
     "name": "krita",
-    "project_path": "extragear/graphics/krita",
+    "project_path": "graphics/krita",
     "repo_path": "graphics/krita"
   },
   "krita-analogies": {
     "description": "Filter that tries to restyle an image using comparison with other images.",
     "name": "krita-analogies",
-    "project_path": "extragear/graphics/krita-extensions/krita-analogies",
+    "project_path": "graphics/krita-extensions/krita-analogies",
     "repo_path": "unmaintained/krita-analogies"
   },
   "krita-ci-utilities": {
     "description": "CI/CD utilities for Krita builds",
     "name": "krita-ci-utilities",
-    "project_path": "playground/packaging/krita-ci-utilities",
+    "project_path": "packaging/krita-ci-utilities",
     "repo_path": "packaging/krita-ci-utilities"
   },
   "krita-cimg": {
     "description": "Extension based on the cimg library. http://cimg.sourceforge.net/",
     "name": "krita-cimg",
-    "project_path": "extragear/graphics/krita-extensions/krita-cimg",
+    "project_path": "graphics/krita-extensions/krita-cimg",
     "repo_path": "unmaintained/krita-cimg"
   },
   "krita-ctlbrush": {
     "description": "Brush written using the Color Transformation Language.",
     "name": "krita-ctlbrush",
-    "project_path": "extragear/graphics/krita-extensions/krita-ctlbrush",
+    "project_path": "graphics/krita-extensions/krita-ctlbrush",
     "repo_path": "unmaintained/krita-ctlbrush"
   },
   "krita-deps-management": {
     "description": "Dependencies management for Krita builds across the various platforms it supports",
     "name": "krita-deps-management",
-    "project_path": "playground/packaging/krita-deps-management",
+    "project_path": "packaging/krita-deps-management",
     "repo_path": "packaging/krita-deps-management"
   },
   "krita-deskew": {
     "description": "Deskew rotates an image such that text is straight, which is useful when dealing with scanned images.",
     "name": "krita-deskew",
-    "project_path": "extragear/graphics/krita-extensions/krita-deskew",
+    "project_path": "graphics/krita-extensions/krita-deskew",
     "repo_path": "unmaintained/krita-deskew"
   },
   "krita-dither": {
     "description": "A dithering plugin for Krita.",
     "name": "krita-dither",
-    "project_path": "extragear/graphics/krita-extensions/krita-dither",
+    "project_path": "graphics/krita-extensions/krita-dither",
     "repo_path": "unmaintained/krita-dither"
   },
   "krita-grayscalizer": {
     "description": "Simulate the use of \u201clens filter\u201d for creating grayscale images.",
     "name": "krita-grayscalizer",
-    "project_path": "extragear/graphics/krita-extensions/krita-grayscalizer",
+    "project_path": "graphics/krita-extensions/krita-grayscalizer",
     "repo_path": "unmaintained/krita-grayscalizer"
   },
   "krita-humanbody": {
     "description": "Canvas decoration that display the outline of a human to help choosing the pose when drawing.",
     "name": "krita-humanbody",
-    "project_path": "extragear/graphics/krita-extensions/krita-humanbody",
+    "project_path": "graphics/krita-extensions/krita-humanbody",
     "repo_path": "unmaintained/krita-humanbody"
   },
   "krita-imagecomplete": {
     "description": "ImageComplete fills in holes in your image with the gradient of the surround",
     "name": "krita-imagecomplete",
-    "project_path": "extragear/graphics/krita-extensions/krita-imagecomplete",
+    "project_path": "graphics/krita-extensions/krita-imagecomplete",
     "repo_path": "unmaintained/krita-imagecomplete"
   },
   "krita-linesampler": {
     "description": "LineSampler \u201csamples\u201d the image with randomly placed lines.",
     "name": "krita-linesampler",
-    "project_path": "extragear/graphics/krita-extensions/krita-linesampler",
+    "project_path": "graphics/krita-extensions/krita-linesampler",
     "repo_path": "unmaintained/krita-linesampler"
   },
   "krita-marketing": {
@@ -3698,7 +3716,7 @@
   "krita-pyramidalsharpening": {
     "description": "Use a pyramid to reconstruct a sharper image.",
     "name": "krita-pyramidalsharpening",
-    "project_path": "extragear/graphics/krita-extensions/krita-pyramidalsharpening",
+    "project_path": "graphics/krita-extensions/krita-pyramidalsharpening",
     "repo_path": "unmaintained/krita-pyramidalsharpening"
   },
   "krono": {
@@ -3710,7 +3728,7 @@
   "kronometer": {
     "description": "Stopwatch application by KDE",
     "name": "kronometer",
-    "project_path": "extragear/utils/kronometer",
+    "project_path": "utils/kronometer",
     "repo_path": "utilities/kronometer"
   },
   "kross": {
@@ -3722,13 +3740,13 @@
   "kross-interpreters": {
     "description": "Language interpreters to enable in-process scripting with Kross",
     "name": "kross-interpreters",
-    "project_path": "kde/kdebindings/kross-interpreters",
+    "project_path": "kdebindings/kross-interpreters",
     "repo_path": "libraries/kross-interpreters"
   },
   "kruler": {
     "description": "A pixel measuring tool by KDE",
     "name": "kruler",
-    "project_path": "kde/kdegraphics/kruler",
+    "project_path": "kdegraphics/kruler",
     "repo_path": "graphics/kruler"
   },
   "krunner": {
@@ -3740,13 +3758,13 @@
   "krusader": {
     "description": "Advanced twin panel (commander style) file manager",
     "name": "krusader",
-    "project_path": "extragear/utils/krusader",
+    "project_path": "utils/krusader",
     "repo_path": "utilities/krusader"
   },
   "ksanecore": {
     "description": "Library providing logic to interface scanners",
     "name": "ksanecore",
-    "project_path": "extragear/libraries/ksanecore",
+    "project_path": "libraries/ksanecore",
     "repo_path": "libraries/ksanecore"
   },
   "ksaneplugin": {
@@ -3764,31 +3782,31 @@
   "kscd": {
     "description": "CD player by KDE",
     "name": "kscd",
-    "project_path": "playground/multimedia/kscd",
+    "project_path": "multimedia/kscd",
     "repo_path": "multimedia/kscd"
   },
   "kscreen": {
     "description": "KDE's screen management software",
     "name": "kscreen",
-    "project_path": "kde/workspace/kscreen",
+    "project_path": "workspace/kscreen",
     "repo_path": "plasma/kscreen"
   },
   "kscreenlocker": {
     "description": "Library and components for secure lock screen architecture",
     "name": "kscreenlocker",
-    "project_path": "kde/workspace/kscreenlocker",
+    "project_path": "workspace/kscreenlocker",
     "repo_path": "plasma/kscreenlocker"
   },
   "ksecrets": {
     "description": "Secrets management infrastructure",
     "name": "ksecrets",
-    "project_path": "playground/utils/ksecrets",
+    "project_path": "utils/ksecrets",
     "repo_path": "utilities/ksecrets"
   },
   "kseexpr": {
     "description": "The embeddable expression engine fork for Krita",
     "name": "kseexpr",
-    "project_path": "kdereview/kseexpr",
+    "project_path": "kseexpr",
     "repo_path": "graphics/kseexpr"
   },
   "kservice": {
@@ -3800,35 +3818,35 @@
   "kshim": {
     "description": "Create a shim to help run your project",
     "name": "kshim",
-    "project_path": "playground/sdk/kshim",
+    "project_path": "sdk/kshim",
     "repo_path": "sdk/kshim"
   },
   "kshisen": {
     "description": "Shisen-Sho is a solitaire-like game played using the standard set of Mahjong tiles",
     "name": "kshisen",
-    "project_path": "kde/kdegames/kshisen",
+    "project_path": "kdegames/kshisen",
     "repo_path": "games/kshisen"
   },
   "ksirk": {
     "description": "KsirK is a computerized version of a well known strategy game",
     "name": "ksirk",
-    "project_path": "kde/kdegames/ksirk",
+    "project_path": "kdegames/ksirk",
     "repo_path": "games/ksirk"
   },
   "ksmtp": {
     "description": "Job-based library to send email through an SMTP server",
     "name": "ksmtp",
-    "project_path": "kde/pim/ksmtp",
+    "project_path": "pim/ksmtp",
     "repo_path": "pim/ksmtp"
   },
   "ksnakeduel": {
     "description": "KSnakeDuel is a simple snake duel game",
     "name": "ksnakeduel",
-    "project_path": "kde/kdegames/ksnakeduel",
+    "project_path": "kdegames/ksnakeduel",
     "repo_path": "games/ksnakeduel"
   },
   "ksnapshot": {
-    "description": "A handy utility primarily designed for taking screenshots\n\nGet KIPI plugins for \"more features\":https://www.elpauer.org/?p=509",
+    "description": "A handy utility primarily designed for taking screenshots",
     "name": "ksnapshot",
     "project_path": "unmaintained/ksnapshot",
     "repo_path": "unmaintained/ksnapshot"
@@ -3836,31 +3854,31 @@
   "kspaceduel": {
     "description": "KSpaceDuel: each of two possible players controls a satellite spaceship orbiting the sun",
     "name": "kspaceduel",
-    "project_path": "kde/kdegames/kspaceduel",
+    "project_path": "kdegames/kspaceduel",
     "repo_path": "games/kspaceduel"
   },
   "ksquares": {
     "description": "KSquares is modeled after the well known pen and paper based game of Dots and Boxes",
     "name": "ksquares",
-    "project_path": "kde/kdegames/ksquares",
+    "project_path": "kdegames/ksquares",
     "repo_path": "games/ksquares"
   },
   "ksshaskpass": {
     "description": "ssh-add helper that uses KWallet and KPasswordDialog",
     "name": "ksshaskpass",
-    "project_path": "kde/workspace/ksshaskpass",
+    "project_path": "workspace/ksshaskpass",
     "repo_path": "plasma/ksshaskpass"
   },
   "kst-plot": {
     "description": "Fast real-time plotting program with light data analysis capabilities",
     "name": "kst-plot",
-    "project_path": "extragear/graphics/kst-plot",
+    "project_path": "graphics/kst-plot",
     "repo_path": "graphics/kst-plot"
   },
   "kstars": {
     "description": "Desktop Planetarium",
     "name": "kstars",
-    "project_path": "extragear/edu/kstars",
+    "project_path": "edu/kstars",
     "repo_path": "education/kstars"
   },
   "kstatusnotifieritem": {
@@ -3872,7 +3890,7 @@
   "ksudoku": {
     "description": "KSudoku is a logic-based symbol placement puzzle",
     "name": "ksudoku",
-    "project_path": "kde/kdegames/ksudoku",
+    "project_path": "kdegames/ksudoku",
     "repo_path": "games/ksudoku"
   },
   "ksvg": {
@@ -3884,43 +3902,43 @@
   "ksysguard": {
     "description": "Resource usage monitor for your computer",
     "name": "ksysguard",
-    "project_path": "kde/workspace/ksysguard",
+    "project_path": "workspace/ksysguard",
     "repo_path": "plasma/ksysguard"
   },
   "ksystemlog": {
     "description": "KDE SystemLog Application",
     "name": "ksystemlog",
-    "project_path": "kde/kdeadmin/ksystemlog",
+    "project_path": "kdeadmin/ksystemlog",
     "repo_path": "system/ksystemlog"
   },
   "ksystemstats": {
     "description": "A plugin based system monitoring daemon.",
     "name": "ksystemstats",
-    "project_path": "kde/workspace/ksystemstats",
+    "project_path": "workspace/ksystemstats",
     "repo_path": "plasma/ksystemstats"
   },
   "kte-collaborative": {
     "description": "KTextEditor plugin which allows to edit text documents collaboratively",
     "name": "kte-collaborative",
-    "project_path": "playground/network/kte-collaborative",
+    "project_path": "network/kte-collaborative",
     "repo_path": "network/kte-collaborative"
   },
   "kteatime": {
     "description": "Handy timer for steeping tea",
     "name": "kteatime",
-    "project_path": "kde/kdeutils/kteatime",
+    "project_path": "kdeutils/kteatime",
     "repo_path": "utilities/kteatime"
   },
   "ktechlab": {
     "description": "IDE for microcontrollers and electronics",
     "name": "ktechlab",
-    "project_path": "playground/devtools/ktechlab",
+    "project_path": "devtools/ktechlab",
     "repo_path": "sdk/ktechlab"
   },
   "ktextaddons": {
     "description": "Various text handling addons",
     "name": "ktextaddons",
-    "project_path": "playground/libs/ktextaddons",
+    "project_path": "libs/ktextaddons",
     "repo_path": "libraries/ktextaddons"
   },
   "ktexteditor": {
@@ -3950,37 +3968,37 @@
   "ktimer": {
     "description": "Little tool to execute programs after some time",
     "name": "ktimer",
-    "project_path": "kde/kdeutils/ktimer",
+    "project_path": "kdeutils/ktimer",
     "repo_path": "utilities/ktimer"
   },
   "ktimetracker": {
     "description": "Todo management and time tracker",
     "name": "ktimetracker",
-    "project_path": "extragear/pim/ktimetracker",
+    "project_path": "pim/ktimetracker",
     "repo_path": "pim/ktimetracker"
   },
   "ktnef": {
     "description": "Libraries to work with TNEF Email Attachments",
     "name": "ktnef",
-    "project_path": "kde/pim/ktnef",
+    "project_path": "pim/ktnef",
     "repo_path": "pim/ktnef"
   },
   "ktorrent": {
     "description": "Powerful BitTorrent client",
     "name": "ktorrent",
-    "project_path": "kde/kdenetwork/ktorrent",
+    "project_path": "kdenetwork/ktorrent",
     "repo_path": "network/ktorrent"
   },
   "ktouch": {
     "description": "Touch Typing Tutor",
     "name": "ktouch",
-    "project_path": "kde/kdeedu/ktouch",
+    "project_path": "kdeedu/ktouch",
     "repo_path": "education/ktouch"
   },
   "ktp-accounts-kcm": {
     "description": "KCM for configuring Telepathy Instant Messaging Accounts",
     "name": "ktp-accounts-kcm",
-    "project_path": "kde/kdenetwork/ktp-accounts-kcm",
+    "project_path": "kdenetwork/ktp-accounts-kcm",
     "repo_path": "network/ktp-accounts-kcm"
   },
   "ktp-active": {
@@ -3992,49 +4010,49 @@
   "ktp-approver": {
     "description": "KDE channel approver for Telepathy",
     "name": "ktp-approver",
-    "project_path": "kde/kdenetwork/ktp-approver",
+    "project_path": "kdenetwork/ktp-approver",
     "repo_path": "network/ktp-approver"
   },
   "ktp-auth-handler": {
     "description": "UI/KWallet integration for passwords and SSL errors on account connection",
     "name": "ktp-auth-handler",
-    "project_path": "kde/kdenetwork/ktp-auth-handler",
+    "project_path": "kdenetwork/ktp-auth-handler",
     "repo_path": "network/ktp-auth-handler"
   },
   "ktp-call-ui": {
     "description": "Voice/video call UI for Telepathy",
     "name": "ktp-call-ui",
-    "project_path": "kde/kdenetwork/ktp-call-ui",
+    "project_path": "kdenetwork/ktp-call-ui",
     "repo_path": "network/ktp-call-ui"
   },
   "ktp-common-internals": {
     "description": "Library for KTp",
     "name": "ktp-common-internals",
-    "project_path": "kde/kdenetwork/ktp-common-internals",
+    "project_path": "kdenetwork/ktp-common-internals",
     "repo_path": "network/ktp-common-internals"
   },
   "ktp-contact-list": {
     "description": "Telepathy contact list application",
     "name": "ktp-contact-list",
-    "project_path": "kde/kdenetwork/ktp-contact-list",
+    "project_path": "kdenetwork/ktp-contact-list",
     "repo_path": "network/ktp-contact-list"
   },
   "ktp-contact-runner": {
     "description": "KRunner plugin for KDE Telepathy",
     "name": "ktp-contact-runner",
-    "project_path": "kde/kdenetwork/ktp-contact-runner",
+    "project_path": "kdenetwork/ktp-contact-runner",
     "repo_path": "network/ktp-contact-runner"
   },
   "ktp-desktop-applets": {
     "description": "KDE Telepathy applets for the Plasma Desktop",
     "name": "ktp-desktop-applets",
-    "project_path": "kde/kdenetwork/ktp-desktop-applets",
+    "project_path": "kdenetwork/ktp-desktop-applets",
     "repo_path": "network/ktp-desktop-applets"
   },
   "ktp-filetransfer-handler": {
     "description": "Telepathy file transfer handler",
     "name": "ktp-filetransfer-handler",
-    "project_path": "kde/kdenetwork/ktp-filetransfer-handler",
+    "project_path": "kdenetwork/ktp-filetransfer-handler",
     "repo_path": "network/ktp-filetransfer-handler"
   },
   "ktp-kde": {
@@ -4046,7 +4064,7 @@
   "ktp-kded-module": {
     "description": "KDED module for KDE Telepathy that takes care of system integration",
     "name": "ktp-kded-module",
-    "project_path": "kde/kdenetwork/ktp-kded-module",
+    "project_path": "kdenetwork/ktp-kded-module",
     "repo_path": "network/ktp-kded-module"
   },
   "ktp-kipi-plugin": {
@@ -4076,7 +4094,7 @@
   "ktp-send-file": {
     "description": "File manager plugin to launch a file transfer job with a specified contact",
     "name": "ktp-send-file",
-    "project_path": "kde/kdenetwork/ktp-send-file",
+    "project_path": "kdenetwork/ktp-send-file",
     "repo_path": "network/ktp-send-file"
   },
   "ktp-ssh-contact": {
@@ -4086,7 +4104,7 @@
     "repo_path": "unmaintained/ktp-ssh-contact"
   },
   "ktp-test-tool": {
-    "description": "A tool for testing out the various components of the KDE Telepathy.\n\nDEPRECATED",
+    "description": "A tool for testing out the various components of the KDE Telepathy",
     "name": "ktp-test-tool",
     "project_path": "unmaintained/ktp-test-tool",
     "repo_path": "unmaintained/ktp-test-tool"
@@ -4100,25 +4118,25 @@
   "ktp-text-ui": {
     "description": "Telepathy handler for text chats",
     "name": "ktp-text-ui",
-    "project_path": "kde/kdenetwork/ktp-text-ui",
+    "project_path": "kdenetwork/ktp-text-ui",
     "repo_path": "network/ktp-text-ui"
   },
   "ktrip": {
     "description": "Public Transport Assistance for Mobile Devices",
     "name": "ktrip",
-    "project_path": "extragear/utils/ktrip",
+    "project_path": "utils/ktrip",
     "repo_path": "utilities/ktrip"
   },
   "ktuberling": {
     "description": "KTuberling is a simple constructor game suitable for children and adults alike",
     "name": "ktuberling",
-    "project_path": "kde/kdegames/ktuberling",
+    "project_path": "kdegames/ktuberling",
     "repo_path": "games/ktuberling"
   },
   "kturtle": {
     "description": "Educational programming environment that uses TurtleSpeak",
     "name": "kturtle",
-    "project_path": "kde/kdeedu/kturtle",
+    "project_path": "kdeedu/kturtle",
     "repo_path": "education/kturtle"
   },
   "kturtle-data": {
@@ -4142,7 +4160,7 @@
   "kube": {
     "description": "Modern groupware client based on QtQuick and Sink",
     "name": "kube",
-    "project_path": "playground/pim/kube",
+    "project_path": "pim/kube",
     "repo_path": "pim/kube"
   },
   "kubeplayer": {
@@ -4154,37 +4172,37 @@
   "kubrick": {
     "description": "Kubrick is based on the famous Rubik's Cube",
     "name": "kubrick",
-    "project_path": "kde/kdegames/kubrick",
+    "project_path": "kdegames/kubrick",
     "repo_path": "games/kubrick"
   },
   "kubuntu-debug-installer": {
     "description": "Program to install debug packages for DrKonqi on Kubuntu",
     "name": "kubuntu-debug-installer",
-    "project_path": "playground/base/kubuntu-debug-installer",
+    "project_path": "base/kubuntu-debug-installer",
     "repo_path": "system/kubuntu-debug-installer"
   },
   "kubuntu-driver-kcm": {
     "description": "KCM that uses Ubuntu driver management system to install proprietary drivers",
     "name": "kubuntu-driver-kcm",
-    "project_path": "playground/base/kubuntu-driver-kcm",
+    "project_path": "base/kubuntu-driver-kcm",
     "repo_path": "system/kubuntu-driver-kcm"
   },
   "kubuntu-notification-helper": {
     "description": "Daemon that presents various notifications to Kubuntu users",
     "name": "kubuntu-notification-helper",
-    "project_path": "playground/base/kubuntu-notification-helper",
+    "project_path": "base/kubuntu-notification-helper",
     "repo_path": "system/kubuntu-notification-helper"
   },
   "kuickshow": {
     "description": "A fast and convenient image viewer",
     "name": "kuickshow",
-    "project_path": "playground/graphics/kuickshow",
+    "project_path": "graphics/kuickshow",
     "repo_path": "graphics/kuickshow"
   },
   "kunifiedpush": {
     "description": "UnifiedPush client components",
     "name": "kunifiedpush",
-    "project_path": "playground/libraries/kunifiedpush",
+    "project_path": "libraries/kunifiedpush",
     "repo_path": "libraries/kunifiedpush"
   },
   "kunitconversion": {
@@ -4196,7 +4214,7 @@
   "kup": {
     "description": "Backup scheduler for the Plasma desktop",
     "name": "kup",
-    "project_path": "extragear/system/kup",
+    "project_path": "system/kup",
     "repo_path": "system/kup"
   },
   "kuser": {
@@ -4232,55 +4250,55 @@
   "kwallet-pam": {
     "description": "PAM Integration with KWallet - Unlock KWallet when you login",
     "name": "kwallet-pam",
-    "project_path": "kde/workspace/kwallet-pam",
+    "project_path": "workspace/kwallet-pam",
     "repo_path": "plasma/kwallet-pam"
   },
   "kwalletmanager": {
     "description": "Tool to manage the passwords on your system",
     "name": "kwalletmanager",
-    "project_path": "kde/kdeutils/kwalletmanager",
+    "project_path": "kdeutils/kwalletmanager",
     "repo_path": "utilities/kwalletmanager"
   },
   "kwave": {
     "description": "Sound editor by KDE",
     "name": "kwave",
-    "project_path": "kde/kdemultimedia/kwave",
+    "project_path": "kdemultimedia/kwave",
     "repo_path": "multimedia/kwave"
   },
   "kwayland": {
     "description": "KWayland provides a Qt-style Client and Server library wrapper for the Wayland libraries.",
     "name": "kwayland",
-    "project_path": "kde/workspace/kwayland",
+    "project_path": "workspace/kwayland",
     "repo_path": "plasma/kwayland"
   },
   "kwayland-integration": {
     "description": "Integration plugins for various KDE frameworks for the Wayland windowing system",
     "name": "kwayland-integration",
-    "project_path": "kde/workspace/kwayland-integration",
+    "project_path": "workspace/kwayland-integration",
     "repo_path": "plasma/kwayland-integration"
   },
   "kwayland-server": {
     "description": "Wayland Server Components built on KDE Frameworks",
     "name": "kwayland-server",
-    "project_path": "kde/workspace/kwayland-server",
+    "project_path": "workspace/kwayland-server",
     "repo_path": "plasma/kwayland-server"
   },
   "kweather": {
     "description": "Weather application for Plasma Mobile",
     "name": "kweather",
-    "project_path": "extragear/utils/kweather",
+    "project_path": "utils/kweather",
     "repo_path": "utilities/kweather"
   },
   "kweathercore": {
     "description": "Library to facilitate retrieval of weather information including forecasts and alerts",
     "name": "kweathercore",
-    "project_path": "extragear/libs/kweathercore",
+    "project_path": "libs/kweathercore",
     "repo_path": "libraries/kweathercore"
   },
   "kwebkitpart": {
     "description": "WebKit browser component available as KPart",
     "name": "kwebkitpart",
-    "project_path": "extragear/base/kwebkitpart",
+    "project_path": "base/kwebkitpart",
     "repo_path": "libraries/kwebkitpart"
   },
   "kwhiteboard": {
@@ -4298,19 +4316,19 @@
   "kwin": {
     "description": "Easy to use, but flexible, Wayland Compositor",
     "name": "kwin",
-    "project_path": "kde/workspace/kwin",
+    "project_path": "workspace/kwin",
     "repo_path": "plasma/kwin"
   },
   "kwin-x11": {
     "description": "Easy to use, but flexible, X Window Manager",
     "name": "kwin-x11",
-    "project_path": "kde/workspace/kwin-x11",
+    "project_path": "workspace/kwin-x11",
     "repo_path": "plasma/kwin-x11"
   },
   "kwindowsaddons": {
     "description": "Runtime components for KDE software on Windows",
     "name": "kwindowsaddons",
-    "project_path": "playground/base/kwindowsaddons",
+    "project_path": "base/kwindowsaddons",
     "repo_path": "libraries/kwindowsaddons"
   },
   "kwindowsystem": {
@@ -4322,19 +4340,19 @@
   "kwooty": {
     "description": "Friendly newsgroup binary downloader for Usenet",
     "name": "kwooty",
-    "project_path": "playground/network/kwooty",
+    "project_path": "network/kwooty",
     "repo_path": "network/kwooty"
   },
   "kwordquiz": {
     "description": "Flash Card Trainer",
     "name": "kwordquiz",
-    "project_path": "kde/kdeedu/kwordquiz",
+    "project_path": "kdeedu/kwordquiz",
     "repo_path": "education/kwordquiz"
   },
   "kwrited": {
     "description": "Listen to traditional system notifications",
     "name": "kwrited",
-    "project_path": "kde/workspace/kwrited",
+    "project_path": "workspace/kwrited",
     "repo_path": "plasma/kwrited"
   },
   "kxmlgui": {
@@ -4352,31 +4370,31 @@
   "kxstitch": {
     "description": "Cross stitch pattern and chart creation",
     "name": "kxstitch",
-    "project_path": "extragear/graphics/kxstitch",
+    "project_path": "graphics/kxstitch",
     "repo_path": "graphics/kxstitch"
   },
   "labplot": {
     "description": "LabPlot is a FREE, open source and cross-platform Data Visualization and Analysis software accessible to everyone.",
     "name": "labplot",
-    "project_path": "extragear/edu/labplot",
+    "project_path": "edu/labplot",
     "repo_path": "education/labplot"
   },
   "lancelot": {
     "description": "Alternative launcher for Plasma with a more complete set of features compared to the default",
     "name": "lancelot",
-    "project_path": "playground/base/lancelot",
+    "project_path": "base/lancelot",
     "repo_path": "plasma/lancelot"
   },
   "latte-dock": {
     "description": "Replacement dock for Plasma desktops, providing an elegant and intuitive experience for your tasks and plasmoids",
     "name": "latte-dock",
-    "project_path": "extragear/base/latte-dock",
+    "project_path": "base/latte-dock",
     "repo_path": "plasma/latte-dock"
   },
   "layer-shell-qt": {
     "description": "Qt component to allow applications to make use of the Wayland wl-layer-shell protocol.",
     "name": "layer-shell-qt",
-    "project_path": "kde/workspace/layer-shell-qt",
+    "project_path": "workspace/layer-shell-qt",
     "repo_path": "plasma/layer-shell-qt"
   },
   "libbluedevil": {
@@ -4388,7 +4406,7 @@
   "libdebconf-kde": {
     "description": "A library that talks debconf protocol used to present questions",
     "name": "libdebconf-kde",
-    "project_path": "extragear/sysadmin/libdebconf-kde",
+    "project_path": "sysadmin/libdebconf-kde",
     "repo_path": "system/libdebconf-kde"
   },
   "libechonest": {
@@ -4406,19 +4424,19 @@
   "libgravatar": {
     "description": "Library that provides Gravatar support",
     "name": "libgravatar",
-    "project_path": "kde/pim/libgravatar",
+    "project_path": "pim/libgravatar",
     "repo_path": "pim/libgravatar"
   },
   "libkcddb": {
     "description": "Library used to retrieve audio CD metadata from the Internet",
     "name": "libkcddb",
-    "project_path": "kde/kdemultimedia/libkcddb",
+    "project_path": "kdemultimedia/libkcddb",
     "repo_path": "multimedia/libkcddb"
   },
   "libkcompactdisc": {
     "description": "Library for interfacing with CDs",
     "name": "libkcompactdisc",
-    "project_path": "kde/kdemultimedia/libkcompactdisc",
+    "project_path": "kdemultimedia/libkcompactdisc",
     "repo_path": "multimedia/libkcompactdisc"
   },
   "libkcw": {
@@ -4430,7 +4448,7 @@
   "libkdcraw": {
     "description": "C++ interface around LibRaw library used to decode RAW picture files",
     "name": "libkdcraw",
-    "project_path": "kde/kdegraphics/libs/libkdcraw",
+    "project_path": "kdegraphics/libs/libkdcraw",
     "repo_path": "graphics/libkdcraw"
   },
   "libkdeedu": {
@@ -4442,25 +4460,25 @@
   "libkdegames": {
     "description": "Common code and data for many KDE games",
     "name": "libkdegames",
-    "project_path": "kde/kdegames/libkdegames",
+    "project_path": "kdegames/libkdegames",
     "repo_path": "games/libkdegames"
   },
   "libkdepim": {
     "description": "Library for common KDE PIM applications",
     "name": "libkdepim",
-    "project_path": "kde/pim/libkdepim",
+    "project_path": "pim/libkdepim",
     "repo_path": "pim/libkdepim"
   },
   "libkeduvocdocument": {
     "description": "Library to parse, convert, and manipulate KVTML files",
     "name": "libkeduvocdocument",
-    "project_path": "kde/kdeedu/libkeduvocdocument",
+    "project_path": "kdeedu/libkeduvocdocument",
     "repo_path": "education/libkeduvocdocument"
   },
   "libkexiv2": {
     "description": "Wrapper around Exiv2 library to manipulate picture metadata as EXIF and XMP",
     "name": "libkexiv2",
-    "project_path": "kde/kdegraphics/libs/libkexiv2",
+    "project_path": "kdegraphics/libs/libkexiv2",
     "repo_path": "graphics/libkexiv2"
   },
   "libkface": {
@@ -4478,43 +4496,43 @@
   "libkgapi": {
     "description": "Library for accessing various Google services via their public API",
     "name": "libkgapi",
-    "project_path": "kde/pim/libkgapi",
+    "project_path": "pim/libkgapi",
     "repo_path": "pim/libkgapi"
   },
   "libkgeomap": {
     "description": "Wrapper around different world-map components to browse and arrange photos over a map",
     "name": "libkgeomap",
-    "project_path": "kde/kdegraphics/libs/libkgeomap",
+    "project_path": "kdegraphics/libs/libkgeomap",
     "repo_path": "graphics/libkgeomap"
   },
   "libkimageannotator": {
     "description": "Utility for annotating images",
     "name": "libkimageannotator",
-    "project_path": "playground/libs/libkimageannotator",
+    "project_path": "libs/libkimageannotator",
     "repo_path": "libraries/libkimageannotator"
   },
   "libkipi": {
     "description": "Qt/C++ interface to use kipi-plugins from KDE image management programs",
     "name": "libkipi",
-    "project_path": "kde/kdegraphics/libs/libkipi",
+    "project_path": "kdegraphics/libs/libkipi",
     "repo_path": "graphics/libkipi"
   },
   "libkleo": {
     "description": "Library that provides cryptography support for mails",
     "name": "libkleo",
-    "project_path": "kde/pim/libkleo",
+    "project_path": "pim/libkleo",
     "repo_path": "pim/libkleo"
   },
   "libkmahjongg": {
     "description": "Common code, backgrounds and tile sets for games using Mahjongg tiles",
     "name": "libkmahjongg",
-    "project_path": "kde/kdegames/libkmahjongg",
+    "project_path": "kdegames/libkmahjongg",
     "repo_path": "games/libkmahjongg"
   },
   "libkomparediff2": {
     "description": "Library to compare files and strings, used in Kompare and KDevelop",
     "name": "libkomparediff2",
-    "project_path": "kde/kdesdk/libkomparediff2",
+    "project_path": "kdesdk/libkomparediff2",
     "repo_path": "sdk/libkomparediff2"
   },
   "libkoralle": {
@@ -4526,47 +4544,47 @@
   "libksane": {
     "description": "Library providing QWidget with all the logic to interface scanners",
     "name": "libksane",
-    "project_path": "kde/kdegraphics/libs/libksane",
+    "project_path": "kdegraphics/libs/libksane",
     "repo_path": "graphics/libksane"
   },
   "libkscreen": {
     "description": "KDE's screen management software",
     "name": "libkscreen",
-    "project_path": "kde/workspace/libkscreen",
+    "project_path": "workspace/libkscreen",
     "repo_path": "plasma/libkscreen"
   },
   "libksieve": {
     "description": "Library which manages Sieve support",
     "name": "libksieve",
-    "project_path": "kde/pim/libksieve",
+    "project_path": "pim/libksieve",
     "repo_path": "pim/libksieve"
   },
   "libksysguard": {
     "description": "Library to retrieve information on the current status of computer hardware",
     "name": "libksysguard",
-    "project_path": "kde/workspace/libksysguard",
+    "project_path": "workspace/libksysguard",
     "repo_path": "plasma/libksysguard"
   },
   "libktorrent": {
     "description": "BitTorrent protocol implementation",
     "name": "libktorrent",
-    "project_path": "kde/kdenetwork/libktorrent",
+    "project_path": "kdenetwork/libktorrent",
     "repo_path": "network/libktorrent"
   },
   "libkubuntu": {
     "description": "Library for Kubuntu platform integration",
     "name": "libkubuntu",
-    "project_path": "playground/base/libkubuntu",
+    "project_path": "base/libkubuntu",
     "repo_path": "libraries/libkubuntu"
   },
   "libkvkontakte": {
     "description": "C++/KF5 library for asynchronous interaction with VK social network web API",
     "name": "libkvkontakte",
-    "project_path": "extragear/libs/libkvkontakte",
+    "project_path": "libs/libkvkontakte",
     "repo_path": "libraries/libkvkontakte"
   },
   "liblikeback": {
-    "description": "A library that allows users to easily give feedback on software\nby embedding itself into every window and providing straight forward dialogs to\nexpress like or dislike of something.",
+    "description": "A library that allows users to easily give feedback on software by embedding itself into every window and providing straight forward dialogs to express like or dislike of something",
     "name": "liblikeback",
     "project_path": "unmaintained/liblikeback",
     "repo_path": "unmaintained/liblikeback"
@@ -4574,31 +4592,31 @@
   "libmediawiki": {
     "description": "C++ interface for MediaWiki-based web services such as Wikipedia",
     "name": "libmediawiki",
-    "project_path": "extragear/libs/libmediawiki",
+    "project_path": "libs/libmediawiki",
     "repo_path": "libraries/libmediawiki"
   },
   "libplasma": {
     "description": "Plasma library and runtime components",
     "name": "libplasma",
-    "project_path": "kde/workspace/libplasma",
+    "project_path": "workspace/libplasma",
     "repo_path": "plasma/libplasma"
   },
   "libqaccessibilityclient": {
     "description": "Accessibilty tools helper library, used e.g. by screen readers",
     "name": "libqaccessibilityclient",
-    "project_path": "extragear/libs/libqaccessibilityclient",
+    "project_path": "libs/libqaccessibilityclient",
     "repo_path": "libraries/libqaccessibilityclient"
   },
   "libqapt": {
     "description": "A Qt wrapper library/APT implementation around the libapt-pkg library",
     "name": "libqapt",
-    "project_path": "extragear/sysadmin/libqapt",
+    "project_path": "sysadmin/libqapt",
     "repo_path": "system/libqapt"
   },
   "libqgit2": {
     "description": "Qt wrapper library around the libgit2 git access library",
     "name": "libqgit2",
-    "project_path": "playground/libs/libqgit2",
+    "project_path": "libs/libqgit2",
     "repo_path": "libraries/libqgit2"
   },
   "libqinfinity": {
@@ -4610,13 +4628,13 @@
   "libqmycroft": {
     "description": "Mycroft integration library using a mock api to integrate apps as skill in mycroft",
     "name": "libqmycroft",
-    "project_path": "playground/libs/libqmycroft",
+    "project_path": "libs/libqmycroft",
     "repo_path": "libraries/libqmycroft"
   },
   "libqsystemd": {
     "description": "Simple Qt systemd interface library",
     "name": "libqsystemd",
-    "project_path": "playground/libs/libqsystemd",
+    "project_path": "libs/libqsystemd",
     "repo_path": "libraries/libqsystemd"
   },
   "libquotient": {
@@ -4652,289 +4670,289 @@
   "libtmdbqt": {
     "description": "Library that can retrieve information about movies from the TMDb web service",
     "name": "libtmdbqt",
-    "project_path": "playground/network/libtmdbqt",
+    "project_path": "network/libtmdbqt",
     "repo_path": "libraries/libtmdbqt"
   },
   "licensedigger": {
     "description": "Tools to convert existing license headers to SPDX compliant headers",
     "name": "licensedigger",
-    "project_path": "playground/sdk/licensedigger",
+    "project_path": "sdk/licensedigger",
     "repo_path": "sdk/licensedigger"
   },
   "licentia": {
     "description": "Choose a license for your project",
     "name": "licentia",
-    "project_path": "kdereview/licentia",
+    "project_path": "licentia",
     "repo_path": "sdk/licentia"
   },
   "lightdm-kde-greeter": {
-    "description": "Login screen using the LightDM framework.\n \n* \"LightDM project\":https://launchpad.net/lightdm\n* \"Bug Tracker\":https://bugs.kde.org/describecomponents.cgi?product=lightdm",
+    "description": "Login screen using the LightDM framework",
     "name": "lightdm-kde-greeter",
-    "project_path": "playground/base/lightdm-kde-greeter",
+    "project_path": "base/lightdm-kde-greeter",
     "repo_path": "plasma/lightdm-kde-greeter"
   },
   "liquidshell": {
     "description": "Basic desktop shell using QtWidgets",
     "name": "liquidshell",
-    "project_path": "extragear/base/liquidshell",
+    "project_path": "base/liquidshell",
     "repo_path": "system/liquidshell"
   },
   "lokalize": {
     "description": "Computer-aided translation",
     "name": "lokalize",
-    "project_path": "kde/kdesdk/lokalize",
+    "project_path": "kdesdk/lokalize",
     "repo_path": "sdk/lokalize"
   },
   "lskat": {
     "description": "Lieutenant Skat (from German Offiziersskat) is a fun and engaging card game for two players",
     "name": "lskat",
-    "project_path": "kde/kdegames/lskat",
+    "project_path": "kdegames/lskat",
     "repo_path": "games/lskat"
   },
   "macports-kde": {
     "description": "Macports Tree for KDE Software",
     "name": "macports-kde",
-    "project_path": "playground/sdk/macports-kde",
+    "project_path": "sdk/macports-kde",
     "repo_path": "unmaintained/macports-kde"
   },
   "mailcommon": {
     "description": "Library which provides support for mail applications",
     "name": "mailcommon",
-    "project_path": "kde/pim/mailcommon",
+    "project_path": "pim/mailcommon",
     "repo_path": "pim/mailcommon"
   },
   "mailimporter": {
     "description": "Library that implements importing of emails from various other email clients",
     "name": "mailimporter",
-    "project_path": "kde/pim/mailimporter",
+    "project_path": "pim/mailimporter",
     "repo_path": "pim/mailimporter"
   },
   "mangonel": {
     "description": "Simple and pretty application launcher",
     "name": "mangonel",
-    "project_path": "extragear/base/mangonel",
+    "project_path": "base/mangonel",
     "repo_path": "utilities/mangonel"
   },
   "marble": {
     "description": "Virtual Globe and World Atlas that you can use to learn more about the Earth",
     "name": "marble",
-    "project_path": "kde/kdeedu/marble",
+    "project_path": "kdeedu/marble",
     "repo_path": "education/marble"
   },
   "mark": {
     "description": "Scientific tool for data annotation",
     "name": "mark",
-    "project_path": "playground/base/mark",
+    "project_path": "base/mark",
     "repo_path": "education/mark"
   },
   "markdownpart": {
     "description": "KPart for rendering Markdown content",
     "name": "markdownpart",
-    "project_path": "kde/kdeutils/markdownpart",
+    "project_path": "kdeutils/markdownpart",
     "repo_path": "utilities/markdownpart"
   },
   "marknote": {
     "description": "A simple markdown note management app",
     "name": "marknote",
-    "project_path": "extragear/office/marknote",
+    "project_path": "office/marknote",
     "repo_path": "office/marknote"
   },
   "massif-visualizer": {
     "description": "Visualizer for Valgrind Massif data files",
     "name": "massif-visualizer",
-    "project_path": "extragear/sdk/massif-visualizer",
+    "project_path": "sdk/massif-visualizer",
     "repo_path": "sdk/massif-visualizer"
   },
   "maui-accounts-dbus-daemon": {
-    "description": "",
+    "description": "Accounts DBus Daemon for Maui",
     "name": "maui-accounts-dbus-daemon",
-    "project_path": "playground/base/maui-accounts-dbus-daemon",
+    "project_path": "base/maui-accounts-dbus-daemon",
     "repo_path": "maui/maui-accounts-dbus-daemon"
   },
   "maui-accounts-gui": {
-    "description": "",
+    "description": "Android Integration for Maui",
     "name": "maui-accounts-gui",
-    "project_path": "playground/base/maui-accounts-gui",
+    "project_path": "base/maui-accounts-gui",
     "repo_path": "maui/maui-accounts-gui"
   },
   "maui-agenda": {
     "description": "Maui Calendar App",
     "name": "maui-agenda",
-    "project_path": "playground/base/maui-agenda",
+    "project_path": "base/maui-agenda",
     "repo_path": "maui/maui-agenda"
   },
   "maui-booth": {
     "description": "A convergent camera app",
     "name": "maui-booth",
-    "project_path": "playground/base/maui-booth",
+    "project_path": "base/maui-booth",
     "repo_path": "maui/maui-booth"
   },
   "maui-clip": {
     "description": "Video player and video collection manager",
     "name": "maui-clip",
-    "project_path": "playground/base/maui-clip",
+    "project_path": "base/maui-clip",
     "repo_path": "maui/maui-clip"
   },
   "maui-communicator": {
     "description": "Contacts and dialer application",
     "name": "maui-communicator",
-    "project_path": "playground/base/maui-communicator",
+    "project_path": "base/maui-communicator",
     "repo_path": "maui/maui-communicator"
   },
   "maui-era": {
     "description": "Maui Clock app",
     "name": "maui-era",
-    "project_path": "playground/base/maui-era",
+    "project_path": "base/maui-era",
     "repo_path": "maui/maui-era"
   },
   "maui-fiery": {
     "description": "A convergent web browser",
     "name": "maui-fiery",
-    "project_path": "playground/base/maui-fiery",
+    "project_path": "base/maui-fiery",
     "repo_path": "maui/maui-fiery"
   },
   "maui-libdavclient": {
     "description": "DAV protocol support for Maui applications",
     "name": "maui-libdavclient",
-    "project_path": "playground/base/maui-libdavclient",
+    "project_path": "base/maui-libdavclient",
     "repo_path": "maui/maui-libdavclient"
   },
   "maui-pix": {
     "description": "Image gallery application",
     "name": "maui-pix",
-    "project_path": "playground/base/maui-pix",
+    "project_path": "base/maui-pix",
     "repo_path": "maui/maui-pix"
   },
   "maui-shelf": {
     "description": "Document and EBook collection manager",
     "name": "maui-shelf",
-    "project_path": "playground/base/maui-shelf",
+    "project_path": "base/maui-shelf",
     "repo_path": "maui/maui-shelf"
   },
   "maui-station": {
     "description": "Convergent terminal emulator",
     "name": "maui-station",
-    "project_path": "playground/base/maui-station",
+    "project_path": "base/maui-station",
     "repo_path": "maui/maui-station"
   },
   "maui-strike": {
     "description": "Strike is a simple minimal IDE for the Linux phones. Code, build, and run from the phone.",
     "name": "maui-strike",
-    "project_path": "playground/sdk/maui-strike",
+    "project_path": "sdk/maui-strike",
     "repo_path": "maui/maui-strike"
   },
   "mauikit": {
     "description": "Templated convergent controls and multi-platform utilities for Maui applications",
     "name": "mauikit",
-    "project_path": "playground/libs/mauikit",
+    "project_path": "libs/mauikit",
     "repo_path": "maui/mauikit"
   },
   "mauikit-accounts": {
     "description": "MauiKit utilities to handle User Accounts",
     "name": "mauikit-accounts",
-    "project_path": "playground/libs/mauikit-accounts",
+    "project_path": "libs/mauikit-accounts",
     "repo_path": "maui/mauikit-accounts"
   },
   "mauikit-archiver": {
     "description": "tQuick plugin for online archived/compressed files management",
     "name": "mauikit-archiver",
-    "project_path": "playground/base/mauikit-archiver",
+    "project_path": "base/mauikit-archiver",
     "repo_path": "maui/mauikit-archiver"
   },
   "mauikit-calendar": {
     "description": "Calendar support components for Maui applications",
     "name": "mauikit-calendar",
-    "project_path": "playground/base/mauikit-calendar",
+    "project_path": "base/mauikit-calendar",
     "repo_path": "maui/mauikit-calendar"
   },
   "mauikit-documents": {
     "description": "MauiKit QtQuick plugins for text editing",
     "name": "mauikit-documents",
-    "project_path": "playground/base/mauikit-documents",
+    "project_path": "base/mauikit-documents",
     "repo_path": "maui/mauikit-documents"
   },
   "mauikit-filebrowsing": {
     "description": "MauiKit File Browsing utilities and controls",
     "name": "mauikit-filebrowsing",
-    "project_path": "playground/libs/mauikit-filebrowsing",
+    "project_path": "libs/mauikit-filebrowsing",
     "repo_path": "maui/mauikit-filebrowsing"
   },
   "mauikit-git": {
     "description": "Git support components for Maui applications",
     "name": "mauikit-git",
-    "project_path": "playground/base/mauikit-git",
+    "project_path": "base/mauikit-git",
     "repo_path": "maui/mauikit-git"
   },
   "mauikit-imagetools": {
     "description": "MauiKit Image Tools Components",
     "name": "mauikit-imagetools",
-    "project_path": "playground/libs/mauikit-imagetools",
+    "project_path": "libs/mauikit-imagetools",
     "repo_path": "maui/mauikit-imagetools"
   },
   "mauikit-sdk": {
     "description": "SDK for Maui applications",
     "name": "mauikit-sdk",
-    "project_path": "playground/base/mauikit-sdk",
+    "project_path": "base/mauikit-sdk",
     "repo_path": "maui/mauikit-sdk"
   },
   "mauikit-terminal": {
     "description": "Terminal support components for Maui applications",
     "name": "mauikit-terminal",
-    "project_path": "playground/base/mauikit-terminal",
+    "project_path": "base/mauikit-terminal",
     "repo_path": "maui/mauikit-terminal"
   },
   "mauikit-texteditor": {
     "description": "MauiKit Text Editor components",
     "name": "mauikit-texteditor",
-    "project_path": "playground/libs/mauikit-texteditor",
+    "project_path": "libs/mauikit-texteditor",
     "repo_path": "maui/mauikit-texteditor"
   },
   "mauiman": {
     "description": "Maui Manager Library. Server and public library API.",
     "name": "mauiman",
-    "project_path": "playground/base/mauiman",
+    "project_path": "base/mauiman",
     "repo_path": "maui/mauiman"
   },
   "mbox-importer": {
     "description": "Wizard to assist with importing MBox email archives into Akonadi",
     "name": "mbox-importer",
-    "project_path": "kde/pim/mbox-importer",
+    "project_path": "pim/mbox-importer",
     "repo_path": "pim/mbox-importer"
   },
   "md4qt": {
     "description": "Header-only C++ library for parsing Markdown.",
     "name": "md4qt",
-    "project_path": "playground/libs/md4qt",
+    "project_path": "libs/md4qt",
     "repo_path": "libraries/md4qt"
   },
   "melon": {
     "description": "Desktop QML file manager",
     "name": "melon",
-    "project_path": "playground/system/melon",
+    "project_path": "system/melon",
     "repo_path": "system/melon"
   },
   "merkuro": {
     "description": "Merkuro is a application suite designed to make handling your emails, calendars, contacts, and tasks simple.",
     "name": "merkuro",
-    "project_path": "kde/pim/merkuro",
+    "project_path": "pim/merkuro",
     "repo_path": "pim/merkuro"
   },
   "messagelib": {
     "description": "Library components for messages (e.g. displaying Akonadi collections)",
     "name": "messagelib",
-    "project_path": "kde/pim/messagelib",
+    "project_path": "pim/messagelib",
     "repo_path": "pim/messagelib"
   },
   "milou": {
     "description": "A dedicated search application built on top of Baloo",
     "name": "milou",
-    "project_path": "kde/workspace/milou",
+    "project_path": "workspace/milou",
     "repo_path": "plasma/milou"
   },
   "mimetreeparser": {
     "description": "Parser for MIME trees",
     "name": "mimetreeparser",
-    "project_path": "kde/pim/mimetreeparser",
+    "project_path": "pim/mimetreeparser",
     "repo_path": "pim/mimetreeparser"
   },
   "ministro": {
@@ -4946,11 +4964,11 @@
   "minuet": {
     "description": "Free and open-source software for music education",
     "name": "minuet",
-    "project_path": "kde/kdeedu/minuet",
+    "project_path": "kdeedu/minuet",
     "repo_path": "education/minuet"
   },
   "modemmanager-qt": {
-    "description": "Qt wrapper for ModemManager DBus API.\n\nReport bugs in bugs.kde.org, under product frameworks-modemmanager-qt.",
+    "description": "Qt wrapper for ModemManager DBus API",
     "name": "modemmanager-qt",
     "project_path": "frameworks/modemmanager-qt",
     "repo_path": "frameworks/modemmanager-qt"
@@ -4964,7 +4982,7 @@
   "mpvqt": {
     "description": "MpvQt is a libmpv wrapper for QtQuick2 and QML",
     "name": "mpvqt",
-    "project_path": "kde/applications/mpvqt",
+    "project_path": "applications/mpvqt",
     "repo_path": "libraries/mpvqt"
   },
   "mrdanga-player": {
@@ -4976,7 +4994,7 @@
   "mtp-server": {
     "description": "MTP server allowing file access to Plasma Mobile devices",
     "name": "mtp-server",
-    "project_path": "playground/mobile/mtp-server",
+    "project_path": "mobile/mtp-server",
     "repo_path": "plasma-mobile/mtp-server"
   },
   "mula": {
@@ -4988,43 +5006,43 @@
   "muon": {
     "description": "A collection of package management tools for Debian-based systems",
     "name": "muon",
-    "project_path": "extragear/sysadmin/muon",
+    "project_path": "sysadmin/muon",
     "repo_path": "system/muon"
   },
   "mycroft-bigscreen-setup": {
     "description": "Bigscreen first boot mycroft configuration and setup skill",
     "name": "mycroft-bigscreen-setup",
-    "project_path": "playground/utils/mycroft-bigscreen-setup",
+    "project_path": "utils/mycroft-bigscreen-setup",
     "repo_path": "plasma-bigscreen/mycroft-bigscreen-setup"
   },
   "mycroft-gui": {
     "description": "The Graphical User Interface used by the Mycroft Mark II and more",
     "name": "mycroft-gui",
-    "project_path": "playground/system/mycroft-gui",
+    "project_path": "system/mycroft-gui",
     "repo_path": "system/mycroft-gui"
   },
   "mycroft-plasmoid": {
     "description": "Plasma integration of different Mycroft AI services",
     "name": "mycroft-plasmoid",
-    "project_path": "extragear/utils/mycroft-plasmoid",
+    "project_path": "utils/mycroft-plasmoid",
     "repo_path": "utilities/mycroft-plasmoid"
   },
   "mycroft-plasmoid-mobile": {
     "description": "Plasma Mobile integration of different Mycroft AI services",
     "name": "mycroft-plasmoid-mobile",
-    "project_path": "playground/utils/mycroft-plasmoid-mobile",
+    "project_path": "utils/mycroft-plasmoid-mobile",
     "repo_path": "plasma-mobile/mycroft-plasmoid-mobile"
   },
   "mycroft-ptt-client": {
     "description": "A simple push to talk client for mycroft based on libinput for USB remotes or external devices that wish to activate the mycroft listener with a button press for Plasma Bigscreen",
     "name": "mycroft-ptt-client",
-    "project_path": "playground/utils/mycroft-ptt-client",
+    "project_path": "utils/mycroft-ptt-client",
     "repo_path": "plasma-bigscreen/mycroft-ptt-client"
   },
   "mycroft-skill-installer": {
     "description": "Voice applications and mycroft skills installer for plasma bigscreen",
     "name": "mycroft-skill-installer",
-    "project_path": "playground/utils/mycroft-skill-installer",
+    "project_path": "utils/mycroft-skill-installer",
     "repo_path": "plasma-bigscreen/mycroft-skill-installer"
   },
   "necessitas-installer-framework": {
@@ -5042,23 +5060,23 @@
   "neochat": {
     "description": "A client for matrix, the decentralized communication protocol",
     "name": "neochat",
-    "project_path": "extragear/network/neochat",
+    "project_path": "network/neochat",
     "repo_path": "network/neochat"
   },
   "neon-docker-images": {
-    "description": "",
+    "description": "Docker packaging environment for KDE Neon",
     "name": "neon-docker-images",
     "project_path": "neon/docker-images",
     "repo_path": "neon/docker-images"
   },
   "neon-neon-repositories": {
-    "description": "",
+    "description": "Repositories for Neon",
     "name": "neon-neon-repositories",
     "project_path": "neon/neon/repositories",
     "repo_path": "neon/neon/repositories"
   },
   "nepomuk-core": {
-    "description": "The core Nepomuk system contains of the central services like file indexing, file system monitoring, query, and of course storage, as well as the corresponding client libraries.\n\nThis is a compile time dependency for kde-runtime.",
+    "description": "Core Nepomuk system components covering file indexing, file system monitoring, data querying and storage and corresponding client libraries",
     "name": "nepomuk-core",
     "project_path": "unmaintained/nepomuk-core",
     "repo_path": "unmaintained/nepomuk-core"
@@ -5076,7 +5094,7 @@
     "repo_path": "unmaintained/nepomuk-tools"
   },
   "nepomuk-web-extractor": {
-    "description": "Extract information for Nepomuk resources from various locations.\nMore information is available in following wiki pages: [[https://techbase.kde.org/Projects/Nepomuk/WebExtractor]]",
+    "description": "Extract information for Nepomuk resources from various locations",
     "name": "nepomuk-web-extractor",
     "project_path": "unmaintained/nepomuk-web-extractor",
     "repo_path": "unmaintained/nepomuk-web-extractor"
@@ -5106,7 +5124,7 @@
     "repo_path": "unmaintained/nepomukextras"
   },
   "nepomukshell": {
-    "description": "NepSaK - The Nepomuk Swiss Army Knife aka. NepomukShell is a maintenance and debugging tool intended for developers. \n\nIt allows to browse, query, and edit Nepomuk resources.",
+    "description": "Browse, query, and edit Nepomuk resources",
     "name": "nepomukshell",
     "project_path": "unmaintained/nepomukshell",
     "repo_path": "unmaintained/nepomukshell"
@@ -5124,27 +5142,27 @@
     "repo_path": "unmaintained/networkmanagement"
   },
   "networkmanager-qt": {
-    "description": "Qt wrapper for NetworkManager API.\n\nReport bugs in bugs.kde.org, under product frameworks-networkmanager-qt.",
+    "description": "Qt wrapper for NetworkManager API.",
     "name": "networkmanager-qt",
     "project_path": "frameworks/networkmanager-qt",
     "repo_path": "frameworks/networkmanager-qt"
   },
   "nomad-style": {
-    "description": "",
+    "description": "Nomad Qt Quick Controls 2 style",
     "name": "nomad-style",
-    "project_path": "playground/base/nomad-style",
+    "project_path": "base/nomad-style",
     "repo_path": "maui/nomad-style"
   },
   "nongurigaeru": {
     "description": "The missing Foundation library for Qt GUI apps.",
     "name": "nongurigaeru",
-    "project_path": "playground/libs/nongurigaeru",
+    "project_path": "libs/nongurigaeru",
     "repo_path": "libraries/nongurigaeru"
   },
   "nota": {
     "description": "Multi-platform text editor",
     "name": "nota",
-    "project_path": "playground/base/nota",
+    "project_path": "base/nota",
     "repo_path": "maui/nota"
   },
   "notably": {
@@ -5156,7 +5174,7 @@
   "notae": {
     "description": "A simple note taking application that automatically saves your work",
     "name": "notae",
-    "project_path": "playground/utils/notae",
+    "project_path": "utils/notae",
     "repo_path": "utilities/notae"
   },
   "notificationsurvey": {
@@ -5168,55 +5186,55 @@
   "ocean-sound-theme": {
     "description": "Ocean Sound Theme for Plasma",
     "name": "ocean-sound-theme",
-    "project_path": "kde/workspace/ocean-sound-theme",
+    "project_path": "workspace/ocean-sound-theme",
     "repo_path": "plasma/ocean-sound-theme"
   },
   "ocs-apiserver": {
     "description": "Backend API server for the software store",
     "name": "ocs-apiserver",
-    "project_path": "playground/www/ocs-apiserver",
+    "project_path": "www/ocs-apiserver",
     "repo_path": "webapps/ocs-apiserver"
   },
   "ocs-cdn": {
     "description": "Content delivery network for the software store",
     "name": "ocs-cdn",
-    "project_path": "playground/www/ocs-cdn",
+    "project_path": "www/ocs-cdn",
     "repo_path": "webapps/ocs-cdn"
   },
   "ocs-fileserver": {
     "description": "File server for the software store",
     "name": "ocs-fileserver",
-    "project_path": "playground/www/ocs-fileserver",
+    "project_path": "www/ocs-fileserver",
     "repo_path": "webapps/ocs-fileserver"
   },
   "ocs-server": {
     "description": "A web server which provides OCS (Open Collaboration Services) functionality, and a web demo client",
     "name": "ocs-server",
-    "project_path": "playground/www/ocs-server",
+    "project_path": "www/ocs-server",
     "repo_path": "webapps/ocs-server"
   },
   "ocs-webserver": {
     "description": "Webserver for running a software store",
     "name": "ocs-webserver",
-    "project_path": "playground/www/ocs-webserver",
+    "project_path": "www/ocs-webserver",
     "repo_path": "webapps/ocs-webserver"
   },
   "okteta": {
     "description": "Hex editor for viewing and editing the raw data of files",
     "name": "okteta",
-    "project_path": "extragear/utils/okteta",
+    "project_path": "utils/okteta",
     "repo_path": "utilities/okteta"
   },
   "okular": {
     "description": "KDE document viewer",
     "name": "okular",
-    "project_path": "kde/kdegraphics/okular",
+    "project_path": "kdegraphics/okular",
     "repo_path": "graphics/okular"
   },
   "optiimage": {
     "description": "Optimize your images with OptiImage, a useful image compressor that supports PNG, JPEG, WebP and SVG file types.",
     "name": "optiimage",
-    "project_path": "playground/graphics/optiimage",
+    "project_path": "graphics/optiimage",
     "repo_path": "graphics/optiimage"
   },
   "osx-patches": {
@@ -5228,7 +5246,7 @@
   "oxygen": {
     "description": "The Oxygen Style for Qt/KDE Applications",
     "name": "oxygen",
-    "project_path": "kde/workspace/oxygen",
+    "project_path": "workspace/oxygen",
     "repo_path": "plasma/oxygen"
   },
   "oxygen-fonts": {
@@ -5240,7 +5258,7 @@
   "oxygen-gtk": {
     "description": "Port of the Oxygen widget theme to GTK",
     "name": "oxygen-gtk",
-    "project_path": "playground/artwork/oxygen-gtk",
+    "project_path": "artwork/oxygen-gtk",
     "repo_path": "plasma/oxygen-gtk"
   },
   "oxygen-icons": {
@@ -5252,7 +5270,7 @@
   "oxygen-sounds": {
     "description": "The Oxygen Sound Theme",
     "name": "oxygen-sounds",
-    "project_path": "kde/workspace/oxygen-sounds",
+    "project_path": "workspace/oxygen-sounds",
     "repo_path": "plasma/oxygen-sounds"
   },
   "oxygen-transparent": {
@@ -5276,61 +5294,61 @@
   "palapeli": {
     "description": "Palapeli is a single-player jigsaw puzzle game",
     "name": "palapeli",
-    "project_path": "kde/kdegames/palapeli",
+    "project_path": "kdegames/palapeli",
     "repo_path": "games/palapeli"
   },
   "paleta": {
     "description": "Color utilities",
     "name": "paleta",
-    "project_path": "playground/base/paleta",
+    "project_path": "base/paleta",
     "repo_path": "maui/paleta"
   },
   "parley": {
     "description": "Vocabulary Trainer",
     "name": "parley",
-    "project_path": "kde/kdeedu/parley",
+    "project_path": "kdeedu/parley",
     "repo_path": "education/parley"
   },
   "partitionmanager": {
     "description": "Manage the disk devices, partitions and file systems on your computer",
     "name": "partitionmanager",
-    "project_path": "kde/kdeadmin/partitionmanager",
+    "project_path": "kdeadmin/partitionmanager",
     "repo_path": "system/partitionmanager"
   },
   "peertube-voice-application": {
     "description": "Peertube video player voice application and mycroft skill for Plasma Bigscreen",
     "name": "peertube-voice-application",
-    "project_path": "playground/utils/peertube-voice-application",
+    "project_path": "utils/peertube-voice-application",
     "repo_path": "plasma-bigscreen/peertube-voice-application"
   },
   "perceptualcolor": {
     "description": "Qt GUI components for choosing colors, with focus on an intuitive and perceptually uniform presentatio",
     "name": "perceptualcolor",
-    "project_path": "playground/libs/perceptualcolor",
+    "project_path": "libs/perceptualcolor",
     "repo_path": "libraries/perceptualcolor"
   },
   "perlkde": {
     "description": "Perl bindings for libraries created by the KDE community.",
     "name": "perlkde",
-    "project_path": "kde/kdebindings/perl/perlkde",
+    "project_path": "kdebindings/perl/perlkde",
     "repo_path": "unmaintained/perlkde"
   },
   "perlqt": {
     "description": "Perl bindings for the Qt libraries.",
     "name": "perlqt",
-    "project_path": "kde/kdebindings/perl/perlqt",
+    "project_path": "kdebindings/perl/perlqt",
     "repo_path": "unmaintained/perlqt"
   },
   "person-viewer": {
     "description": "Simple address book application displaying info about aggregated contacts",
     "name": "person-viewer",
-    "project_path": "playground/pim/person-viewer",
+    "project_path": "pim/person-viewer",
     "repo_path": "unmaintained/person-viewer"
   },
   "peruse": {
-    "description": "A comic book viewer and creator based on Frameworks 5, for use on multiple form factors",
+    "description": "A comic book viewer and creator",
     "name": "peruse",
-    "project_path": "extragear/graphics/peruse",
+    "project_path": "graphics/peruse",
     "repo_path": "graphics/peruse"
   },
   "phoneblocker": {
@@ -5402,31 +5420,31 @@
   "picmi": {
     "description": "A nonogram logic game by KDE",
     "name": "picmi",
-    "project_path": "kde/kdegames/picmi",
+    "project_path": "kdegames/picmi",
     "repo_path": "games/picmi"
   },
   "pico-wizard": {
     "description": "A Post Installation Configuration Wizard for Linux OSes",
     "name": "pico-wizard",
-    "project_path": "playground/base/pico-wizard",
+    "project_path": "base/pico-wizard",
     "repo_path": "plasma/pico-wizard"
   },
   "pikasso": {
     "description": "Simple drawing programs using Kirigami for the UI and Rust for the rendering.",
     "name": "pikasso",
-    "project_path": "playground/graphics/pikasso",
+    "project_path": "graphics/pikasso",
     "repo_path": "graphics/pikasso"
   },
   "pim-data-exporter": {
     "description": "Application to assist you with backing up and archiving of PIM data",
     "name": "pim-data-exporter",
-    "project_path": "kde/pim/pim-data-exporter",
+    "project_path": "pim/pim-data-exporter",
     "repo_path": "pim/pim-data-exporter"
   },
   "pim-sieve-editor": {
     "description": "Application to assist with editing IMAP Sieve filters",
     "name": "pim-sieve-editor",
-    "project_path": "kde/pim/pim-sieve-editor",
+    "project_path": "pim/pim-sieve-editor",
     "repo_path": "pim/pim-sieve-editor"
   },
   "pim-storage-service-manager": {
@@ -5438,19 +5456,19 @@
   "pim-technical-roadmap": {
     "description": "Project to track the PIM Technical Roadmap",
     "name": "pim-technical-roadmap",
-    "project_path": "playground/pim/pim-technical-roadmap",
+    "project_path": "pim/pim-technical-roadmap",
     "repo_path": "pim/pim-technical-roadmap"
   },
   "pimcommon": {
     "description": "Common library components for KDE PIM",
     "name": "pimcommon",
-    "project_path": "kde/pim/pimcommon",
+    "project_path": "pim/pimcommon",
     "repo_path": "pim/pimcommon"
   },
   "plank-player": {
     "description": "Multimedia Player for playing local files on Plasma Bigscreen allowing navigation with just a remote control",
     "name": "plank-player",
-    "project_path": "kde/workspace/plank-player",
+    "project_path": "workspace/plank-player",
     "repo_path": "plasma/plank-player"
   },
   "plasma-active-kickstart": {
@@ -5468,37 +5486,37 @@
   "plasma-active-window-control": {
     "description": "Active Window Control applet for the Plasma Desktop",
     "name": "plasma-active-window-control",
-    "project_path": "extragear/base/plasma-active-window-control",
+    "project_path": "base/plasma-active-window-control",
     "repo_path": "plasma/plasma-active-window-control"
   },
   "plasma-activities": {
     "description": "Core components for the KDE's Activities System",
     "name": "plasma-activities",
-    "project_path": "kde/workspace/plasma-activities",
+    "project_path": "workspace/plasma-activities",
     "repo_path": "plasma/plasma-activities"
   },
   "plasma-activities-stats": {
     "description": "A library for accessing the usage data collected by the activities system.",
     "name": "plasma-activities-stats",
-    "project_path": "kde/workspace/plasma-activities-stats",
+    "project_path": "workspace/plasma-activities-stats",
     "repo_path": "plasma/plasma-activities-stats"
   },
   "plasma-bigscreen": {
     "description": "Plasma shell for TVs",
     "name": "plasma-bigscreen",
-    "project_path": "kde/workspace/plasma-bigscreen",
+    "project_path": "workspace/plasma-bigscreen",
     "repo_path": "plasma/plasma-bigscreen"
   },
   "plasma-browser-integration": {
     "description": "Components necessary to integrate browsers into the Plasma Desktop",
     "name": "plasma-browser-integration",
-    "project_path": "kde/workspace/plasma-browser-integration",
+    "project_path": "workspace/plasma-browser-integration",
     "repo_path": "plasma/plasma-browser-integration"
   },
   "plasma-camera": {
     "description": "Camera application for Plasma Mobile",
     "name": "plasma-camera",
-    "project_path": "extragear/base/plasma-camera",
+    "project_path": "base/plasma-camera",
     "repo_path": "plasma-mobile/plasma-camera"
   },
   "plasma-crystal": {
@@ -5510,37 +5528,37 @@
   "plasma-desktop": {
     "description": "Plasma for the Desktop",
     "name": "plasma-desktop",
-    "project_path": "kde/workspace/plasma-desktop",
+    "project_path": "workspace/plasma-desktop",
     "repo_path": "plasma/plasma-desktop"
   },
   "plasma-dialer": {
     "description": "Dialer for Plasma Mobile",
     "name": "plasma-dialer",
-    "project_path": "extragear/mobile/plasma-dialer",
+    "project_path": "mobile/plasma-dialer",
     "repo_path": "plasma-mobile/plasma-dialer"
   },
   "plasma-disks": {
     "description": "Monitors S.M.A.R.T. capable devices for imminent failure.",
     "name": "plasma-disks",
-    "project_path": "kde/workspace/plasma-disks",
+    "project_path": "workspace/plasma-disks",
     "repo_path": "plasma/plasma-disks"
   },
   "plasma-firewall": {
     "description": "Control Panel for your system firewall",
     "name": "plasma-firewall",
-    "project_path": "kde/workspace/plasma-firewall",
+    "project_path": "workspace/plasma-firewall",
     "repo_path": "plasma/plasma-firewall"
   },
   "plasma-integration": {
     "description": "Qt Platform Theme integration plugins for Plasma Workspaces",
     "name": "plasma-integration",
-    "project_path": "kde/workspace/plasma-integration",
+    "project_path": "workspace/plasma-integration",
     "repo_path": "plasma/plasma-integration"
   },
   "plasma-keyboard": {
     "description": "Virtual Keyboard for Qt based desktops",
     "name": "plasma-keyboard",
-    "project_path": "playground/workspace/plasma-keyboard",
+    "project_path": "workspace/plasma-keyboard",
     "repo_path": "plasma/plasma-keyboard"
   },
   "plasma-lionmail": {
@@ -5549,16 +5567,22 @@
     "project_path": "unmaintained/plasma-lionmail",
     "repo_path": "unmaintained/plasma-lionmail"
   },
+  "plasma-login-manager": {
+    "description": "Plasma Login Manager",
+    "name": "plasma-login-manager",
+    "project_path": "workspace/plasma-login-manager",
+    "repo_path": "plasma/plasma-login-manager"
+  },
   "plasma-maliit-framework": {
     "description": "Framework for Maliit integration with Plasma",
     "name": "plasma-maliit-framework",
-    "project_path": "playground/mobile/plasma-maliit-framework",
+    "project_path": "mobile/plasma-maliit-framework",
     "repo_path": "plasma-mobile/plasma-maliit-framework"
   },
   "plasma-maliit-plugins": {
     "description": "Plasma integration for Maliit virtual keyboard",
     "name": "plasma-maliit-plugins",
-    "project_path": "playground/mobile/plasma-maliit-plugins",
+    "project_path": "mobile/plasma-maliit-plugins",
     "repo_path": "plasma-mobile/plasma-maliit-plugins"
   },
   "plasma-mediacenter": {
@@ -5570,13 +5594,13 @@
   "plasma-meetings": {
     "description": "Project to track the bi-weekly Plasma team meetings",
     "name": "plasma-meetings",
-    "project_path": "playground/workspace/plasma-meetings",
+    "project_path": "workspace/plasma-meetings",
     "repo_path": "plasma/plasma-meetings"
   },
   "plasma-mobile": {
     "description": "Plasma shell for mobile devices",
     "name": "plasma-mobile",
-    "project_path": "kde/workspace/plasma-mobile",
+    "project_path": "workspace/plasma-mobile",
     "repo_path": "plasma/plasma-mobile"
   },
   "plasma-mobile-config": {
@@ -5594,97 +5618,97 @@
   "plasma-mobile-history": {
     "description": "A complete Plasma workspace targeted from small handheld devices to larger tablets.",
     "name": "plasma-mobile-history",
-    "project_path": "extragear/base/plasma-mobile-history",
+    "project_path": "base/plasma-mobile-history",
     "repo_path": "unmaintained/plasma-mobile-history"
   },
   "plasma-mobile-sounds": {
     "description": "Sounds for Plasma Mobile devices",
     "name": "plasma-mobile-sounds",
-    "project_path": "playground/mobile/plasma-mobile-sounds",
+    "project_path": "mobile/plasma-mobile-sounds",
     "repo_path": "plasma-mobile/plasma-mobile-sounds"
   },
   "plasma-nano": {
     "description": "A minimal Plasma shell package",
     "name": "plasma-nano",
-    "project_path": "kde/workspace/plasma-nano",
+    "project_path": "workspace/plasma-nano",
     "repo_path": "plasma/plasma-nano"
   },
   "plasma-nm": {
     "description": "Plasma applet written in QML for managing network connections",
     "name": "plasma-nm",
-    "project_path": "kde/workspace/plasma-nm",
+    "project_path": "workspace/plasma-nm",
     "repo_path": "plasma/plasma-nm"
   },
   "plasma-pa": {
     "description": "Plasma applet for audio volume management using PulseAudio",
     "name": "plasma-pa",
-    "project_path": "kde/workspace/plasma-pa",
+    "project_path": "workspace/plasma-pa",
     "repo_path": "plasma/plasma-pa"
   },
   "plasma-packagekit": {
     "description": "Plasma applet to monitor Packagekit",
     "name": "plasma-packagekit",
-    "project_path": "playground/base/plasma-packagekit",
+    "project_path": "base/plasma-packagekit",
     "repo_path": "system/plasma-packagekit"
   },
   "plasma-pass": {
     "description": "Plasma applet for the Pass password manager",
     "name": "plasma-pass",
-    "project_path": "extragear/base/plasma-pass",
+    "project_path": "base/plasma-pass",
     "repo_path": "plasma/plasma-pass"
   },
   "plasma-phone-settings": {
     "description": "Configuration files for Plasma Mobile deployments",
     "name": "plasma-phone-settings",
-    "project_path": "playground/mobile/plasma-phone-settings",
+    "project_path": "mobile/plasma-phone-settings",
     "repo_path": "plasma-mobile/plasma-phone-settings"
   },
   "plasma-phonebook": {
     "description": "Phone book for Plasma Mobile",
     "name": "plasma-phonebook",
-    "project_path": "extragear/base/plasma-phonebook",
+    "project_path": "base/plasma-phonebook",
     "repo_path": "plasma-mobile/plasma-phonebook"
   },
   "plasma-pk-updates": {
     "description": "Plasma applet for software updates using PackageKit",
     "name": "plasma-pk-updates",
-    "project_path": "playground/base/plasma-pk-updates",
+    "project_path": "base/plasma-pk-updates",
     "repo_path": "system/plasma-pk-updates"
   },
   "plasma-redshift-control": {
     "description": "Redshift control applet for the Plasma Desktop",
     "name": "plasma-redshift-control",
-    "project_path": "extragear/base/plasma-redshift-control",
+    "project_path": "base/plasma-redshift-control",
     "repo_path": "plasma/plasma-redshift-control"
   },
   "plasma-remotecontrollers": {
     "description": "Translate various input device events into keyboard and pointer events",
     "name": "plasma-remotecontrollers",
-    "project_path": "kde/workspace/plasma-remotecontrollers",
+    "project_path": "workspace/plasma-remotecontrollers",
     "repo_path": "plasma-bigscreen/plasma-remotecontrollers"
   },
   "plasma-samegame": {
     "description": "Samegame clone suitable for mobile devices",
     "name": "plasma-samegame",
-    "project_path": "extragear/base/plasma-samegame",
+    "project_path": "base/plasma-samegame",
     "repo_path": "plasma-mobile/plasma-samegame"
   },
   "plasma-sdk": {
     "description": "Applications useful for Plasma development",
     "name": "plasma-sdk",
-    "project_path": "kde/workspace/plasma-sdk",
+    "project_path": "workspace/plasma-sdk",
     "repo_path": "plasma/plasma-sdk"
   },
   "plasma-settings": {
     "description": "Settings application for Plasma Mobile",
     "name": "plasma-settings",
-    "project_path": "extragear/base/plasma-settings",
+    "project_path": "base/plasma-settings",
     "repo_path": "plasma-mobile/plasma-settings"
   },
   "plasma-simplemenu": {
     "description": "Simplified menu for your Plasma Desktop",
     "name": "plasma-simplemenu",
-    "project_path": "extragear/base/plasma-simplemenu",
+    "project_path": "base/plasma-simplemenu",
     "repo_path": "plasma/plasma-simplemenu"
   },
   "plasma-systemd-integration": {
@@ -5696,25 +5720,25 @@
   "plasma-systemmonitor": {
     "description": "An interface for monitoring system sensors, process information and other system resources",
     "name": "plasma-systemmonitor",
-    "project_path": "kde/workspace/plasma-systemmonitor",
+    "project_path": "workspace/plasma-systemmonitor",
     "repo_path": "plasma/plasma-systemmonitor"
   },
   "plasma-tests": {
     "description": "Tests for the Plasma Workspace",
     "name": "plasma-tests",
-    "project_path": "kde/workspace/plasma-tests",
+    "project_path": "workspace/plasma-tests",
     "repo_path": "plasma/plasma-tests"
   },
   "plasma-thunderbolt": {
     "description": "Plasma integration for controlling Thunderbolt devices",
     "name": "plasma-thunderbolt",
-    "project_path": "kde/workspace/plasma-thunderbolt",
+    "project_path": "workspace/plasma-thunderbolt",
     "repo_path": "plasma/plasma-thunderbolt"
   },
   "plasma-vault": {
     "description": "Plasma applet and services for creating encrypted vaults",
     "name": "plasma-vault",
-    "project_path": "kde/workspace/plasma-vault",
+    "project_path": "workspace/plasma-vault",
     "repo_path": "plasma/plasma-vault"
   },
   "plasma-wallpaper-updater": {
@@ -5732,37 +5756,37 @@
   "plasma-welcome": {
     "description": "A friendly onboarding wizard for Plasma",
     "name": "plasma-welcome",
-    "project_path": "kde/workspace/plasma-welcome",
+    "project_path": "workspace/plasma-welcome",
     "repo_path": "plasma/plasma-welcome"
   },
   "plasma-workspace": {
     "description": "Various components needed to run a Plasma-based environment",
     "name": "plasma-workspace",
-    "project_path": "kde/workspace/plasma-workspace",
+    "project_path": "workspace/plasma-workspace",
     "repo_path": "plasma/plasma-workspace"
   },
   "plasma-workspace-wallpapers": {
     "description": "Wallpapers for Plasma Workspaces",
     "name": "plasma-workspace-wallpapers",
-    "project_path": "kde/workspace/plasma-workspace-wallpapers",
+    "project_path": "workspace/plasma-workspace-wallpapers",
     "repo_path": "plasma/plasma-workspace-wallpapers"
   },
   "plasma5support": {
     "description": "Support components for porting from KF5/Qt5 to KF6/Qt6",
     "name": "plasma5support",
-    "project_path": "kde/workspace/plasma5support",
+    "project_path": "workspace/plasma5support",
     "repo_path": "plasma/plasma5support"
   },
   "plasmate": {
     "description": "Plasma Applet Development Environment",
     "name": "plasmate",
-    "project_path": "playground/sdk/plasmate",
+    "project_path": "sdk/plasmate",
     "repo_path": "unmaintained/plasmate"
   },
   "plasmatube": {
     "description": "Kirigami YouTube video player based on QtMultimedia and youtube-dl",
     "name": "plasmatube",
-    "project_path": "playground/mobile/plasmatube",
+    "project_path": "mobile/plasmatube",
     "repo_path": "multimedia/plasmatube"
   },
   "plasmoid-eventlist": {
@@ -5774,31 +5798,31 @@
   "plymouth-kcm": {
     "description": "KCM to manage the Plymouth (Boot) theme",
     "name": "plymouth-kcm",
-    "project_path": "kde/workspace/plymouth-kcm",
+    "project_path": "workspace/plymouth-kcm",
     "repo_path": "plasma/plymouth-kcm"
   },
   "pokipoki": {
     "description": "Persistent object framework",
     "name": "pokipoki",
-    "project_path": "kdereview/pokipoki",
+    "project_path": "pokipoki",
     "repo_path": "libraries/pokipoki"
   },
   "polinpin": {
     "description": "Site for conducting tests",
     "name": "polinpin",
-    "project_path": "playground/www/polinpin",
+    "project_path": "www/polinpin",
     "repo_path": "webapps/polinpin"
   },
   "polkit-kde-agent-1": {
     "description": "Daemon providing a Polkit authentication UI for Plasma",
     "name": "polkit-kde-agent-1",
-    "project_path": "kde/workspace/polkit-kde-agent-1",
+    "project_path": "workspace/polkit-kde-agent-1",
     "repo_path": "plasma/polkit-kde-agent-1"
   },
   "polkit-kde-kcmodules-1": {
     "description": "Set of configuration modules which allows administrator to change polkit settings.",
     "name": "polkit-kde-kcmodules-1",
-    "project_path": "playground/system/polkit-kde-kcmodules-1",
+    "project_path": "system/polkit-kde-kcmodules-1",
     "repo_path": "system/polkit-kde-kcmodules-1"
   },
   "polkit-qt-1": {
@@ -5810,7 +5834,7 @@
   "pology": {
     "description": "Library and collection of tools for in-depth processing of PO files",
     "name": "pology",
-    "project_path": "playground/sdk/pology",
+    "project_path": "sdk/pology",
     "repo_path": "sdk/pology"
   },
   "poppler": {
@@ -5822,25 +5846,25 @@
   "powerdevil": {
     "description": "Manages the power consumption settings of a Plasma shell",
     "name": "powerdevil",
-    "project_path": "kde/workspace/powerdevil",
+    "project_path": "workspace/powerdevil",
     "repo_path": "plasma/powerdevil"
   },
   "powerplant": {
     "description": "An app to keep track of your plants' needs",
     "name": "powerplant",
-    "project_path": "playground/utils/powerplant",
+    "project_path": "utils/powerplant",
     "repo_path": "utilities/powerplant"
   },
   "poxml": {
     "description": "Translate DocBook XML files using gettext PO files",
     "name": "poxml",
-    "project_path": "kde/kdesdk/poxml",
+    "project_path": "kdesdk/poxml",
     "repo_path": "sdk/poxml"
   },
   "print-manager": {
     "description": "A tool for managing print jobs and printers",
     "name": "print-manager",
-    "project_path": "kde/workspace/print-manager",
+    "project_path": "workspace/print-manager",
     "repo_path": "plasma/print-manager"
   },
   "printer-applet": {
@@ -5870,7 +5894,7 @@
   "pulseaudio-qt": {
     "description": "Qt bindings for libpulse",
     "name": "pulseaudio-qt",
-    "project_path": "extragear/libs/pulseaudio-qt",
+    "project_path": "libs/pulseaudio-qt",
     "repo_path": "libraries/pulseaudio-qt"
   },
   "purpose": {
@@ -5882,19 +5906,19 @@
   "pvfviewer": {
     "description": "PC Stitch Pattern Viewer",
     "name": "pvfviewer",
-    "project_path": "extragear/graphics/pvfviewer",
+    "project_path": "graphics/pvfviewer",
     "repo_path": "graphics/pvfviewer"
   },
   "pykde4": {
     "description": "Python KDE bindings using PyQt4 SIP technology.",
     "name": "pykde4",
-    "project_path": "kde/kdebindings/python/pykde4",
+    "project_path": "kdebindings/python/pykde4",
     "repo_path": "unmaintained/pykde4"
   },
   "pykde5": {
     "description": "Python bindings for KF5",
     "name": "pykde5",
-    "project_path": "kde/kdebindings/python/pykde5",
+    "project_path": "kdebindings/python/pykde5",
     "repo_path": "libraries/pykde5"
   },
   "qca": {
@@ -5912,19 +5936,19 @@
   "qml-lsp": {
     "description": "Collection of QML tools, including qml-lsp, qml-dap, and qml-refactor-fairy",
     "name": "qml-lsp",
-    "project_path": "playground/sdk/qml-lsp",
+    "project_path": "sdk/qml-lsp",
     "repo_path": "sdk/qml-lsp"
   },
   "qmlkonsole": {
     "description": "Terminal app for Plasma Mobile",
     "name": "qmlkonsole",
-    "project_path": "playground/mobile/qmlkonsole",
+    "project_path": "mobile/qmlkonsole",
     "repo_path": "plasma-mobile/qmlkonsole"
   },
   "qmlonline": {
     "description": "Browser based QML Renderer",
     "name": "qmlonline",
-    "project_path": "playground/www/qmlonline",
+    "project_path": "www/qmlonline",
     "repo_path": "webapps/qmlonline"
   },
   "qmltermwidget": {
@@ -5942,7 +5966,7 @@
   "qqc2-breeze-style": {
     "description": "Breeze inspired QQC2 Style",
     "name": "qqc2-breeze-style",
-    "project_path": "kde/workspace/qqc2-breeze-style",
+    "project_path": "workspace/qqc2-breeze-style",
     "repo_path": "plasma/qqc2-breeze-style"
   },
   "qqc2-desktop-style": {
@@ -5954,7 +5978,7 @@
   "qrca": {
     "description": "QR code scanner for Plasma Mobile",
     "name": "qrca",
-    "project_path": "kdereview/utilities/qrca",
+    "project_path": "utilities/qrca",
     "repo_path": "utilities/qrca"
   },
   "qt1": {
@@ -5978,13 +6002,13 @@
   "qtcurve": {
     "description": "Style engine for Qt and other toolkits",
     "name": "qtcurve",
-    "project_path": "extragear/base/qtcurve",
+    "project_path": "base/qtcurve",
     "repo_path": "system/qtcurve"
   },
   "qtjolie": {
     "description": "Qt binding to use the Jolie service-oriented framework",
     "name": "qtjolie",
-    "project_path": "playground/libs/qtjolie",
+    "project_path": "libs/qtjolie",
     "repo_path": "libraries/qtjolie"
   },
   "qtkeychain": {
@@ -5996,49 +6020,49 @@
   "qtruby": {
     "description": "Ruby bindings for the Qt libraries.",
     "name": "qtruby",
-    "project_path": "kde/kdebindings/ruby/qtruby",
+    "project_path": "kdebindings/ruby/qtruby",
     "repo_path": "unmaintained/qtruby"
   },
   "quanta": {
     "description": "Quanta, an IDE for Web Development based on the KDevelop Platform.",
     "name": "quanta",
-    "project_path": "playground/devtools/quanta",
+    "project_path": "devtools/quanta",
     "repo_path": "unmaintained/quanta"
   },
   "qxmpp": {
     "description": "C++ XMPP client and server library",
     "name": "qxmpp",
-    "project_path": "playground/libs/qxmpp",
+    "project_path": "libs/qxmpp",
     "repo_path": "libraries/qxmpp"
   },
   "qyoto": {
     "description": ".NET/Mono bindings for the Qt libraries.",
     "name": "qyoto",
-    "project_path": "kde/kdebindings/csharp/qyoto",
+    "project_path": "kdebindings/csharp/qyoto",
     "repo_path": "unmaintained/qyoto"
   },
   "rattlesnake": {
     "description": "Rattlesnake is a metronome app for mobile and desktop.",
     "name": "rattlesnake",
-    "project_path": "playground/multimedia/rattlesnake",
+    "project_path": "multimedia/rattlesnake",
     "repo_path": "multimedia/rattlesnake"
   },
   "raven": {
     "description": "A mail client for Plasma Mobile",
     "name": "raven",
-    "project_path": "playground/mobile/raven",
+    "project_path": "mobile/raven",
     "repo_path": "plasma-mobile/raven"
   },
   "rcharactersheet": {
     "description": "Rolisteam Character Set Shared Components",
     "name": "rcharactersheet",
-    "project_path": "playground/games/rcharactersheet",
+    "project_path": "games/rcharactersheet",
     "repo_path": "rolisteam/rcharactersheet"
   },
   "rcse": {
     "description": "Character Set IDE for Rolisteam applications.",
     "name": "rcse",
-    "project_path": "playground/games/rcse",
+    "project_path": "games/rcse",
     "repo_path": "rolisteam/rcse"
   },
   "rekollect": {
@@ -6056,13 +6080,13 @@
   "release-buddy": {
     "description": "KDE Release and Packaging System",
     "name": "release-buddy",
-    "project_path": "playground/utils/release-buddy",
+    "project_path": "utils/release-buddy",
     "repo_path": "unmaintained/release-buddy"
   },
   "releaseme": {
     "description": "Release script framework",
     "name": "releaseme",
-    "project_path": "playground/sdk/releaseme",
+    "project_path": "sdk/releaseme",
     "repo_path": "sdk/releaseme"
   },
   "repo-management": {
@@ -6074,79 +6098,79 @@
   "ring-kde": {
     "description": "Qt-based Ring communication framework (www.ring.cx) client",
     "name": "ring-kde",
-    "project_path": "extragear/pim/ring-kde",
+    "project_path": "pim/ring-kde",
     "repo_path": "network/ring-kde"
   },
   "rkward": {
     "description": "Easily extensible and easy-to-use IDE/GUI for R",
     "name": "rkward",
-    "project_path": "extragear/education/rkward",
+    "project_path": "education/rkward",
     "repo_path": "education/rkward"
   },
   "rocs": {
     "description": "An educational Graph Theory IDE",
     "name": "rocs",
-    "project_path": "kde/kdeedu/rocs",
+    "project_path": "kdeedu/rocs",
     "repo_path": "education/rocs"
   },
   "rolisteam": {
     "description": "Virtual Tabletop Backend for Games",
     "name": "rolisteam",
-    "project_path": "playground/games/rolisteam",
+    "project_path": "games/rolisteam",
     "repo_path": "rolisteam/rolisteam"
   },
   "rolisteam-common": {
     "description": "Shared Components for Rolisteam",
     "name": "rolisteam-common",
-    "project_path": "playground/games/rolisteam-common",
+    "project_path": "games/rolisteam-common",
     "repo_path": "rolisteam/rolisteam-common"
   },
   "rolisteam-community-data": {
     "description": "Contributed Resources for Rolisteam Applications (Character Sheets, Themes, etc)",
     "name": "rolisteam-community-data",
-    "project_path": "playground/games/rolisteam-community-data",
+    "project_path": "games/rolisteam-community-data",
     "repo_path": "rolisteam/rolisteam-community-data"
   },
   "rolisteam-diceparser": {
     "description": "Rolisteam Dice Handling Components",
     "name": "rolisteam-diceparser",
-    "project_path": "playground/games/rolisteam-diceparser",
+    "project_path": "games/rolisteam-diceparser",
     "repo_path": "rolisteam/rolisteam-diceparser"
   },
   "rolisteam-packaging": {
     "description": "Packaging resources for Rolisteam (Windows, Mac, Docker image, Snap and Debian packages)",
     "name": "rolisteam-packaging",
-    "project_path": "playground/games/rolisteam-packaging",
+    "project_path": "games/rolisteam-packaging",
     "repo_path": "rolisteam/rolisteam-packaging"
   },
   "rolisteam-plugins": {
     "description": "Various Shared Plugins for Rolisteam",
     "name": "rolisteam-plugins",
-    "project_path": "playground/games/rolisteam-plugins",
+    "project_path": "games/rolisteam-plugins",
     "repo_path": "rolisteam/rolisteam-plugins"
   },
   "rsibreak": {
     "description": "Helps prevent Repetitive Strain Injury by reminding you to take a break",
     "name": "rsibreak",
-    "project_path": "extragear/utils/rsibreak",
+    "project_path": "utils/rsibreak",
     "repo_path": "utilities/rsibreak"
   },
   "ruqola": {
     "description": "KDE client for Rocket Chat",
     "name": "ruqola",
-    "project_path": "extragear/network/ruqola",
+    "project_path": "network/ruqola",
     "repo_path": "network/ruqola"
   },
   "rust-qt-binding-generator": {
     "description": "Generate bindings to use Rust code in Qt and QML",
     "name": "rust-qt-binding-generator",
-    "project_path": "extragear/sdk/rust-qt-binding-generator",
+    "project_path": "sdk/rust-qt-binding-generator",
     "repo_path": "sdk/rust-qt-binding-generator"
   },
   "samba-mounter": {
     "description": "Samba Share Mounter",
     "name": "samba-mounter",
-    "project_path": "playground/base/samba-mounter",
+    "project_path": "base/samba-mounter",
     "repo_path": "system/samba-mounter"
   },
   "scribo": {
@@ -6158,13 +6182,13 @@
   "sddm-kcm": {
     "description": "Configuration module for SDDM",
     "name": "sddm-kcm",
-    "project_path": "kde/workspace/sddm-kcm",
+    "project_path": "workspace/sddm-kcm",
     "repo_path": "plasma/sddm-kcm"
   },
   "selenium-webdriver-at-spi": {
     "description": "Selenium/Appium WebDriver implementation based on AT-SPI Accessibility",
     "name": "selenium-webdriver-at-spi",
-    "project_path": "playground/sdk/selenium-webdriver-at-spi",
+    "project_path": "sdk/selenium-webdriver-at-spi",
     "repo_path": "sdk/selenium-webdriver-at-spi"
   },
   "sflphone-kde": {
@@ -6182,7 +6206,7 @@
   "signon-kwallet-extension": {
     "description": "KWallet integration for the SignOn framework (gitlab.com/accounts-sso)",
     "name": "signon-kwallet-extension",
-    "project_path": "kde/kdenetwork/signon-kwallet-extension",
+    "project_path": "kdenetwork/signon-kwallet-extension",
     "repo_path": "network/signon-kwallet-extension"
   },
   "signond": {
@@ -6212,97 +6236,97 @@
   "sink": {
     "description": "Offline caching, synchronization and indexing system for PIM data",
     "name": "sink",
-    "project_path": "playground/pim/sink",
+    "project_path": "pim/sink",
     "repo_path": "pim/sink"
   },
   "skanlite": {
     "description": "Lite image scanning application",
     "name": "skanlite",
-    "project_path": "kde/kdegraphics/skanlite",
+    "project_path": "kdegraphics/skanlite",
     "repo_path": "graphics/skanlite"
   },
   "skanpage": {
     "description": "Utility to scan images and multi-page documents",
     "name": "skanpage",
-    "project_path": "kde/kdeutils/skanpage",
+    "project_path": "kdeutils/skanpage",
     "repo_path": "utilities/skanpage"
   },
   "skladnik": {
     "description": "Skladnik is the Japanese warehouse keeper sokoban game",
     "name": "skladnik",
-    "project_path": "extragear/games/skladnik",
+    "project_path": "games/skladnik",
     "repo_path": "games/skladnik"
   },
   "skrooge": {
     "description": "Personal finance manager that aims at being powerful and intuitive",
     "name": "skrooge",
-    "project_path": "extragear/office/skrooge",
+    "project_path": "office/skrooge",
     "repo_path": "office/skrooge"
   },
   "smaragd": {
     "description": "KWin plugin to support Emerald themes in KDE",
     "name": "smaragd",
-    "project_path": "playground/artwork/smaragd",
+    "project_path": "artwork/smaragd",
     "repo_path": "plasma/smaragd"
   },
   "smb4k": {
     "description": "Advanced network neighborhood browser and Samba share mounting utility",
     "name": "smb4k",
-    "project_path": "extragear/network/smb4k",
+    "project_path": "network/smb4k",
     "repo_path": "network/smb4k"
   },
   "smokegen": {
     "description": "A general purpose C++ parser with a plugin infrastructure enabling ''generators'' to be written, which can do various things with the C++ AST. It is currently used for generating the various SMOKE libraries.",
     "name": "smokegen",
-    "project_path": "kde/kdebindings/smoke/smokegen",
+    "project_path": "kdebindings/smoke/smokegen",
     "repo_path": "unmaintained/smokegen"
   },
   "smokekde": {
     "description": "SMOKE bindings for libraries created by the KDE community. Used by language bindings.",
     "name": "smokekde",
-    "project_path": "kde/kdebindings/smoke/smokekde",
+    "project_path": "kdebindings/smoke/smokekde",
     "repo_path": "unmaintained/smokekde"
   },
   "smokeqt": {
     "description": "SMOKE bindings for the Qt libraries. Used by language bindings.",
     "name": "smokeqt",
-    "project_path": "kde/kdebindings/smoke/smokeqt",
+    "project_path": "kdebindings/smoke/smokeqt",
     "repo_path": "unmaintained/smokeqt"
   },
   "snap-kcm": {
     "description": "KCM allowing changing permissions which have granted to installed Snap applications.",
     "name": "snap-kcm",
-    "project_path": "kdereview/snap-kcm",
+    "project_path": "snap-kcm",
     "repo_path": "plasma/snap-kcm"
   },
   "snap-kf5": {
     "description": "Content Snap for Qt5 and KF5",
     "name": "snap-kf5",
-    "project_path": "playground/packaging/snap-kf5",
+    "project_path": "packaging/snap-kf5",
     "repo_path": "packaging/snap-kf5"
   },
   "snap-kf5-launcher": {
     "description": "Launcher for Content Snap for Qt5 and KF5",
     "name": "snap-kf5-launcher",
-    "project_path": "playground/packaging/snap-kf5-launcher",
+    "project_path": "packaging/snap-kf5-launcher",
     "repo_path": "packaging/snap-kf5-launcher"
   },
   "snapcraft-kde-applications": {
     "description": "Snapcraft packaging files for some KDE Applications",
     "name": "snapcraft-kde-applications",
-    "project_path": "playground/packaging/snapcraft-kde-applications",
+    "project_path": "packaging/snapcraft-kde-applications",
     "repo_path": "packaging/snapcraft-kde-applications"
   },
   "snorenotify": {
     "description": "Multi-platform Qt notification framework",
     "name": "snorenotify",
-    "project_path": "playground/libs/snorenotify",
+    "project_path": "libs/snorenotify",
     "repo_path": "libraries/snorenotify"
   },
   "snoretoast": {
     "description": "Command-line application capable of creating Windows Toast notifications",
     "name": "snoretoast",
-    "project_path": "playground/libs/snoretoast",
+    "project_path": "libs/snoretoast",
     "repo_path": "libraries/snoretoast"
   },
   "solid": {
@@ -6332,19 +6356,19 @@
   "soundcloud-voice-application": {
     "description": "Soundcloud music player voice application and mycroft skill for Plasma Bigscreen",
     "name": "soundcloud-voice-application",
-    "project_path": "playground/utils/soundcloud-voice-application",
+    "project_path": "utils/soundcloud-voice-application",
     "repo_path": "plasma-bigscreen/soundcloud-voice-application"
   },
   "spacebar": {
     "description": "SMS/MMS application for Plasma Mobile",
     "name": "spacebar",
-    "project_path": "extragear/mobile/spacebar",
+    "project_path": "mobile/spacebar",
     "repo_path": "plasma-mobile/spacebar"
   },
   "spectacle": {
     "description": "Screenshot capture utility",
     "name": "spectacle",
-    "project_path": "kde/kdegraphics/spectacle",
+    "project_path": "kdegraphics/spectacle",
     "repo_path": "graphics/spectacle"
   },
   "sprinter": {
@@ -6374,19 +6398,19 @@
   "step": {
     "description": "Interactive physics simulator",
     "name": "step",
-    "project_path": "kde/kdeedu/step",
+    "project_path": "kdeedu/step",
     "repo_path": "education/step"
   },
   "stibium": {
     "description": "Stibium is a version of KDE developed as a web application, using personal cloud services to store data.",
     "name": "stibium",
-    "project_path": "playground/www/stibium",
+    "project_path": "www/stibium",
     "repo_path": "unmaintained/stibium"
   },
   "stopmotion": {
     "description": "Grab the frames of your animation!",
     "name": "stopmotion",
-    "project_path": "playground/multimedia/stopmotion",
+    "project_path": "multimedia/stopmotion",
     "repo_path": "multimedia/stopmotion"
   },
   "strigi": {
@@ -6422,7 +6446,7 @@
   "subtitlecomposer": {
     "description": "Video subtitle editor",
     "name": "subtitlecomposer",
-    "project_path": "kde/kdemultimedia/subtitlecomposer",
+    "project_path": "kdemultimedia/subtitlecomposer",
     "repo_path": "multimedia/subtitlecomposer"
   },
   "superbuild": {
@@ -6440,43 +6464,43 @@
   "svgmod": {
     "description": "Apply system colors to plasma rendered SVGs",
     "name": "svgmod",
-    "project_path": "playground/devtools/svgmod",
+    "project_path": "devtools/svgmod",
     "repo_path": "unmaintained/svgmod"
   },
   "svgpart": {
     "description": "A KPart for SVG support",
     "name": "svgpart",
-    "project_path": "kde/kdegraphics/svgpart",
+    "project_path": "kdegraphics/svgpart",
     "repo_path": "graphics/svgpart"
   },
   "sweeper": {
     "description": "Application that helps to clean unwanted traces the user leaves on the system",
     "name": "sweeper",
-    "project_path": "kde/kdeutils/sweeper",
+    "project_path": "kdeutils/sweeper",
     "repo_path": "utilities/sweeper"
   },
   "symboleditor": {
     "description": "Application to create libraries of QPainterPath objects with rendering hints",
     "name": "symboleditor",
-    "project_path": "extragear/graphics/symboleditor",
+    "project_path": "graphics/symboleditor",
     "repo_path": "graphics/symboleditor"
   },
   "symmy": {
     "description": "GPG symmetric encryption frontend",
     "name": "symmy",
-    "project_path": "extragear/utils/symmy",
+    "project_path": "utils/symmy",
     "repo_path": "utilities/symmy"
   },
   "synchrotron": {
     "description": "An OCS compatible web service for publishing application add-ons from upstream projects directly to users via a git repository.",
     "name": "synchrotron",
-    "project_path": "playground/www/synchrotron",
+    "project_path": "www/synchrotron",
     "repo_path": "unmaintained/synchrotron"
   },
   "synchrotron-sources": {
     "description": "An OCS compatible web service for publishing application add-ons from upstream projects directly to users via a git repository.",
     "name": "synchrotron-sources",
-    "project_path": "playground/www/synchrotron-sources",
+    "project_path": "www/synchrotron-sources",
     "repo_path": "unmaintained/synchrotron-sources"
   },
   "syndication": {
@@ -6498,13 +6522,13 @@
     "repo_path": "sysadmin/activityfilter"
   },
   "sysadmin-appimage-tooling": {
-    "description": "",
+    "description": "Appimage tooling for KDE applications",
     "name": "sysadmin-appimage-tooling",
     "project_path": "sysadmin/appimage-tooling",
     "repo_path": "sysadmin/appimage-tooling"
   },
   "sysadmin-appstream-metainfo-release-update": {
-    "description": "Updates AppStream Metainfo files for new releases of your software\r\n",
+    "description": "Updates AppStream Metainfo files for new releases of your software",
     "name": "sysadmin-appstream-metainfo-release-update",
     "project_path": "sysadmin/appstream-metainfo-release-update",
     "repo_path": "sysadmin/appstream-metainfo-release-update"
@@ -6516,7 +6540,7 @@
     "repo_path": "sysadmin/binary-factory-tooling"
   },
   "sysadmin-bugzilla-bot": {
-    "description": "",
+    "description": "Bot for bugzilla maintenance",
     "name": "sysadmin-bugzilla-bot",
     "project_path": "sysadmin/bugzilla-bot",
     "repo_path": "sysadmin/bugzilla-bot"
@@ -6570,25 +6594,25 @@
     "repo_path": "sysadmin/sysadmin-docs"
   },
   "sysadmin-geoip-service-backend": {
-    "description": "",
+    "description": "GeoIP resolution service",
     "name": "sysadmin-geoip-service-backend",
     "project_path": "sysadmin/geoip-service-backend",
     "repo_path": "sysadmin/geoip-service-backend"
   },
   "sysadmin-gerrit-all-projects": {
-    "description": "",
+    "description": "Empty repository",
     "name": "sysadmin-gerrit-all-projects",
     "project_path": "sysadmin/gerrit-all-projects",
     "repo_path": "sysadmin/gerrit-all-projects"
   },
   "sysadmin-gerrit-ci-matrix": {
-    "description": "",
+    "description": "Gerrit project compilation and test status matrix",
     "name": "sysadmin-gerrit-ci-matrix",
     "project_path": "sysadmin/gerrit-ci-matrix",
     "repo_path": "sysadmin/gerrit-ci-matrix"
   },
   "sysadmin-gerrit-gear": {
-    "description": "",
+    "description": "Component of Zuul and Gerrit system",
     "name": "sysadmin-gerrit-gear",
     "project_path": "sysadmin/gerrit-gear",
     "repo_path": "sysadmin/gerrit-gear"
@@ -6600,43 +6624,43 @@
     "repo_path": "sysadmin/gerrit-imported-projects"
   },
   "sysadmin-gerrit-infra-projects": {
-    "description": "",
+    "description": "Empty repository",
     "name": "sysadmin-gerrit-infra-projects",
     "project_path": "sysadmin/gerrit-infra-projects",
     "repo_path": "sysadmin/gerrit-infra-projects"
   },
   "sysadmin-gerrit-kde-ci-checked-projects": {
-    "description": "",
+    "description": "Empty repository",
     "name": "sysadmin-gerrit-kde-ci-checked-projects",
     "project_path": "sysadmin/gerrit-kde-ci-checked-projects",
     "repo_path": "sysadmin/gerrit-kde-ci-checked-projects"
   },
   "sysadmin-gerrit-kde-ci-enforced-projects": {
-    "description": "",
+    "description": "Empty repository",
     "name": "sysadmin-gerrit-kde-ci-enforced-projects",
     "project_path": "sysadmin/gerrit-kde-ci-enforced-projects",
     "repo_path": "sysadmin/gerrit-kde-ci-enforced-projects"
   },
   "sysadmin-gerrit-kde-traditional-projects": {
-    "description": "",
+    "description": "Empty repository",
     "name": "sysadmin-gerrit-kde-traditional-projects",
     "project_path": "sysadmin/gerrit-kde-traditional-projects",
     "repo_path": "sysadmin/gerrit-kde-traditional-projects"
   },
   "sysadmin-gerrit-project-config": {
-    "description": "",
+    "description": "Configuration for some Gerrit CI components",
     "name": "sysadmin-gerrit-project-config",
     "project_path": "sysadmin/gerrit-project-config",
     "repo_path": "sysadmin/gerrit-project-config"
   },
   "sysadmin-gerrit-turbo-hipster": {
-    "description": "",
+    "description": "Turbo hipster setup for Gerrit",
     "name": "sysadmin-gerrit-turbo-hipster",
     "project_path": "sysadmin/gerrit-turbo-hipster",
     "repo_path": "sysadmin/gerrit-turbo-hipster"
   },
   "sysadmin-gerrit-zuul": {
-    "description": "",
+    "description": "Code and configuration for Zuul instance",
     "name": "sysadmin-gerrit-zuul",
     "project_path": "sysadmin/gerrit-zuul",
     "repo_path": "sysadmin/gerrit-zuul"
@@ -6702,55 +6726,55 @@
     "repo_path": "sysadmin/neon-appstream-extra-metainfo"
   },
   "sysadmin-neon-image-syncd": {
-    "description": "",
+    "description": "Neon image RSync daemon",
     "name": "sysadmin-neon-image-syncd",
     "project_path": "sysadmin/neon-image-syncd",
     "repo_path": "sysadmin/neon-image-syncd"
   },
   "sysadmin-neon-logind-cleanup": {
-    "description": "",
+    "description": "Logind session cleaner for Neon",
     "name": "sysadmin-neon-logind-cleanup",
     "project_path": "sysadmin/neon-logind-cleanup",
     "repo_path": "sysadmin/neon-logind-cleanup"
   },
   "sysadmin-neon-openqa": {
-    "description": "",
+    "description": "Neon components for OpenQA",
     "name": "sysadmin-neon-openqa",
     "project_path": "sysadmin/neon-openqa",
     "repo_path": "sysadmin/neon-openqa"
   },
   "sysadmin-neon-server-deploy": {
-    "description": "",
+    "description": "Tooling for Neon server deployment",
     "name": "sysadmin-neon-server-deploy",
     "project_path": "sysadmin/neon-server-deploy",
     "repo_path": "sysadmin/neon-server-deploy"
   },
   "sysadmin-neon-sftp-bridge": {
-    "description": "",
+    "description": "Bridging daemon for Neon SFTP-to-HTTP",
     "name": "sysadmin-neon-sftp-bridge",
     "project_path": "sysadmin/neon-sftp-bridge",
     "repo_path": "sysadmin/neon-sftp-bridge"
   },
   "sysadmin-neon-tooling": {
-    "description": "",
+    "description": "Tooling for Neon",
     "name": "sysadmin-neon-tooling",
     "project_path": "sysadmin/neon-tooling",
     "repo_path": "sysadmin/neon-tooling"
   },
   "sysadmin-projects-api": {
-    "description": "",
+    "description": "API for Projects",
     "name": "sysadmin-projects-api",
     "project_path": "sysadmin/projects-api",
     "repo_path": "sysadmin/projects-api"
   },
   "sysadmin-rbot-plugin-kde-bugzilla": {
-    "description": "",
+    "description": "RBot plugin for resolving Bugzilla items",
     "name": "sysadmin-rbot-plugin-kde-bugzilla",
     "project_path": "sysadmin/rbot-plugin-kde-bugzilla",
     "repo_path": "sysadmin/rbot-plugin-kde-bugzilla"
   },
   "sysadmin-rbot-plugin-kde-phabricator": {
-    "description": "",
+    "description": "RBot plugin for resolving Phabricator items",
     "name": "sysadmin-rbot-plugin-kde-phabricator",
     "project_path": "sysadmin/rbot-plugin-kde-phabricator",
     "repo_path": "sysadmin/rbot-plugin-kde-phabricator"
@@ -6794,13 +6818,13 @@
   "systemdgenie": {
     "description": "Systemd managment utility",
     "name": "systemdgenie",
-    "project_path": "playground/sysadmin/systemdgenie",
+    "project_path": "sysadmin/systemdgenie",
     "repo_path": "system/systemdgenie"
   },
   "systemsettings": {
     "description": "Control center to configure your Plasma Desktop",
     "name": "systemsettings",
-    "project_path": "kde/workspace/systemsettings",
+    "project_path": "workspace/systemsettings",
     "repo_path": "plasma/systemsettings"
   },
   "taglib": {
@@ -6818,19 +6842,19 @@
   "telepathy-logger-qt": {
     "description": "Qt wrapper around TpLogger client library",
     "name": "telepathy-logger-qt",
-    "project_path": "extragear/network/telepathy/telepathy-logger-qt",
+    "project_path": "network/telepathy/telepathy-logger-qt",
     "repo_path": "network/telepathy-logger-qt"
   },
   "tellico": {
     "description": "Collection management software, free and simple",
     "name": "tellico",
-    "project_path": "extragear/office/tellico",
+    "project_path": "office/tellico",
     "repo_path": "office/tellico"
   },
   "telly-skout": {
     "description": "Convergent TV guide based on Kirigami.",
     "name": "telly-skout",
-    "project_path": "extragear/utilities/telly-skout",
+    "project_path": "utilities/telly-skout",
     "repo_path": "utilities/telly-skout"
   },
   "threadweaver": {
@@ -6842,43 +6866,43 @@
   "tikzkit": {
     "description": "WYSIWYG editor to create PGF/TikZ pictures",
     "name": "tikzkit",
-    "project_path": "playground/graphics/tikzkit",
+    "project_path": "graphics/tikzkit",
     "repo_path": "graphics/tikzkit"
   },
   "toad": {
     "description": "Organize your tasks",
     "name": "toad",
-    "project_path": "playground/utilities/toad",
+    "project_path": "utilities/toad",
     "repo_path": "utilities/toad"
   },
   "tok": {
     "description": "Telegram client built using Kirigami",
     "name": "tok",
-    "project_path": "playground/network/tok",
+    "project_path": "network/tok",
     "repo_path": "network/tok"
   },
   "tokodon": {
     "description": "Tokodon is a Mastodon client for Plasma and Plasma Mobile",
     "name": "tokodon",
-    "project_path": "extragear/network/tokodon",
+    "project_path": "network/tokodon",
     "repo_path": "network/tokodon"
   },
   "totalreqall": {
     "description": "A program for memorizing the Bible and other works. Uses the Sword library.",
     "name": "totalreqall",
-    "project_path": "playground/utilities/totalreqall",
+    "project_path": "utilities/totalreqall",
     "repo_path": "utilities/totalreqall"
   },
   "trainer": {
     "description": "Application to help you practice sport exercises with a description and duration",
     "name": "trainer",
-    "project_path": "playground/mobile/trainer",
+    "project_path": "mobile/trainer",
     "repo_path": "plasma-mobile/trainer"
   },
   "trojita": {
     "description": "Fast, lightweight and standard-compliant IMAP e-mail client",
     "name": "trojita",
-    "project_path": "playground/pim/trojita",
+    "project_path": "pim/trojita",
     "repo_path": "pim/trojita"
   },
   "tupi": {
@@ -6890,37 +6914,37 @@
   "twine2": {
     "description": "Python bindings SIP updater that processes C++ header files into Riverbank SIP",
     "name": "twine2",
-    "project_path": "playground/bindings/twine2",
+    "project_path": "bindings/twine2",
     "repo_path": "libraries/twine2"
   },
   "ubiquity-slideshow-neon": {
     "description": "Neon slideshow for Ubiquity",
     "name": "ubiquity-slideshow-neon",
-    "project_path": "playground/base/ubiquity-slideshow-neon",
+    "project_path": "base/ubiquity-slideshow-neon",
     "repo_path": "system/ubiquity-slideshow-neon"
   },
   "ufw-kde": {
     "description": "GUI Interface for Uncomplicated Firewall (UFW).",
     "name": "ufw-kde",
-    "project_path": "playground/sysadmin/ufw-kde",
+    "project_path": "sysadmin/ufw-kde",
     "repo_path": "unmaintained/ufw-kde"
   },
   "umbrello": {
     "description": "GUI for diagramming Unified Modelling Language (UML)",
     "name": "umbrello",
-    "project_path": "kde/kdesdk/umbrello",
+    "project_path": "kdesdk/umbrello",
     "repo_path": "sdk/umbrello"
   },
   "union": {
     "description": "A Qt style supporting both QtQuick and QtWidgets.",
     "name": "union",
-    "project_path": "playground/workspace/union",
+    "project_path": "workspace/union",
     "repo_path": "plasma/union"
   },
   "upnp-lib-qt": {
     "description": "UPnP wrapper for Qt",
     "name": "upnp-lib-qt",
-    "project_path": "playground/base/upnp-lib-qt",
+    "project_path": "base/upnp-lib-qt",
     "repo_path": "libraries/upnp-lib-qt"
   },
   "user-manager": {
@@ -6932,13 +6956,13 @@
   "vail": {
     "description": "Communicate using Morse",
     "name": "vail",
-    "project_path": "playground/utils/vail",
+    "project_path": "utils/vail",
     "repo_path": "utilities/vail"
   },
   "vakzination": {
     "description": "Vakzination manages your health certificates like vaccination, test, and recovery certificates.",
     "name": "vakzination",
-    "project_path": "playground/pim/vakzination",
+    "project_path": "pim/vakzination",
     "repo_path": "pim/vakzination"
   },
   "veritas": {
@@ -6950,19 +6974,19 @@
   "vvave": {
     "description": "Multi-platform media player",
     "name": "vvave",
-    "project_path": "playground/multimedia/vvave",
+    "project_path": "multimedia/vvave",
     "repo_path": "maui/vvave"
   },
   "wacomtablet": {
     "description": "GUI for Wacom Linux drivers that supports different button/pen layout profiles",
     "name": "wacomtablet",
-    "project_path": "kde/workspace/wacomtablet",
+    "project_path": "workspace/wacomtablet",
     "repo_path": "plasma/wacomtablet"
   },
   "washipad": {
     "description": "A minimalist application for sketchnoting",
     "name": "washipad",
-    "project_path": "playground/utils/washipad",
+    "project_path": "utils/washipad",
     "repo_path": "graphics/washipad"
   },
   "wayland": {
@@ -8054,13 +8078,13 @@
   "whoopsie-kcm": {
     "description": "A KCM for talking to Ubuntu error tracker submission system Whoopsie",
     "name": "whoopsie-kcm",
-    "project_path": "playground/base/whoopsie-kcm",
+    "project_path": "base/whoopsie-kcm",
     "repo_path": "system/whoopsie-kcm"
   },
   "wicd-kde": {
-    "description": "A Wicd client built on the KDE Development Platform.\n\n!http://kde-apps.org/CONTENT/content-pre1/132366-1.png!",
+    "description": "A Wicd client built on the KDE Development Platform",
     "name": "wicd-kde",
-    "project_path": "extragear/network/wicd-kde",
+    "project_path": "network/wicd-kde",
     "repo_path": "unmaintained/wicd-kde"
   },
   "wiki-reader": {
@@ -8072,139 +8096,139 @@
   "wikidata-voice-application": {
     "description": "Wikidata information voice application and mycroft skill for Plasma Bigscreen",
     "name": "wikidata-voice-application",
-    "project_path": "playground/utils/wikidata-voice-application",
+    "project_path": "utils/wikidata-voice-application",
     "repo_path": "plasma-bigscreen/wikidata-voice-application"
   },
   "wikitolearn-backend-for-frontend": {
     "description": "Backend for the Frontend System of WIkiToLearn",
     "name": "wikitolearn-backend-for-frontend",
-    "project_path": "playground/www/wikitolearn-backend-for-frontend",
+    "project_path": "www/wikitolearn-backend-for-frontend",
     "repo_path": "unmaintained/wikitolearn-backend-for-frontend"
   },
   "wikitolearn-chapters-backend": {
     "description": "Chapters Backend for WikiToLearn",
     "name": "wikitolearn-chapters-backend",
-    "project_path": "playground/www/wikitolearn-chapters-backend",
+    "project_path": "www/wikitolearn-chapters-backend",
     "repo_path": "unmaintained/wikitolearn-chapters-backend"
   },
   "wikitolearn-content-migration": {
     "description": "Content Migration Assistants for WikiToLearn",
     "name": "wikitolearn-content-migration",
-    "project_path": "playground/www/wikitolearn-content-migration",
+    "project_path": "www/wikitolearn-content-migration",
     "repo_path": "unmaintained/wikitolearn-content-migration"
   },
   "wikitolearn-course-midtier": {
     "description": "Mid Tier Course Support for WikiToLearn",
     "name": "wikitolearn-course-midtier",
-    "project_path": "playground/www/wikitolearn-course-midtier",
+    "project_path": "www/wikitolearn-course-midtier",
     "repo_path": "unmaintained/wikitolearn-course-midtier"
   },
   "wikitolearn-courses-backend": {
     "description": "Courses Backend for WikiToLearn",
     "name": "wikitolearn-courses-backend",
-    "project_path": "playground/www/wikitolearn-courses-backend",
+    "project_path": "www/wikitolearn-courses-backend",
     "repo_path": "unmaintained/wikitolearn-courses-backend"
   },
   "wikitolearn-coursessecurity-backend": {
     "description": "Backend Components of Course Security system for WikiToLearn",
     "name": "wikitolearn-coursessecurity-backend",
-    "project_path": "playground/www/wikitolearn-coursessecurity-backend",
+    "project_path": "www/wikitolearn-coursessecurity-backend",
     "repo_path": "unmaintained/wikitolearn-coursessecurity-backend"
   },
   "wikitolearn-docs": {
     "description": "Documentation for WikiToLearn",
     "name": "wikitolearn-docs",
-    "project_path": "playground/www/wikitolearn-docs",
+    "project_path": "www/wikitolearn-docs",
     "repo_path": "unmaintained/wikitolearn-docs"
   },
   "wikitolearn-docs-atundo": {
     "description": "Atundo Documentation for WikiToLearn",
     "name": "wikitolearn-docs-atundo",
-    "project_path": "playground/www/wikitolearn-docs-atundo",
+    "project_path": "www/wikitolearn-docs-atundo",
     "repo_path": "unmaintained/wikitolearn-docs-atundo"
   },
   "wikitolearn-frontend": {
     "description": "Frontend for WikiToLearn",
     "name": "wikitolearn-frontend",
-    "project_path": "playground/www/wikitolearn-frontend",
+    "project_path": "www/wikitolearn-frontend",
     "repo_path": "unmaintained/wikitolearn-frontend"
   },
   "wikitolearn-keycloak-mediawiki-btypepassword-patch": {
     "description": "btypepassword patch for Keycloak's Mediawiki integration",
     "name": "wikitolearn-keycloak-mediawiki-btypepassword-patch",
-    "project_path": "playground/www/wikitolearn-keycloak-mediawiki-btypepassword-patch",
+    "project_path": "www/wikitolearn-keycloak-mediawiki-btypepassword-patch",
     "repo_path": "unmaintained/wikitolearn-keycloak-mediawiki-btypepassword-patch"
   },
   "wikitolearn-keycloak-theme": {
     "description": "Keycloak Theme used by WikiToLearn",
     "name": "wikitolearn-keycloak-theme",
-    "project_path": "playground/www/wikitolearn-keycloak-theme",
+    "project_path": "www/wikitolearn-keycloak-theme",
     "repo_path": "unmaintained/wikitolearn-keycloak-theme"
   },
   "wikitolearn-math-backend": {
     "description": "Math Backend for WikiToLearn",
     "name": "wikitolearn-math-backend",
-    "project_path": "playground/www/wikitolearn-math-backend",
+    "project_path": "www/wikitolearn-math-backend",
     "repo_path": "unmaintained/wikitolearn-math-backend"
   },
   "wikitolearn-math-midtier": {
     "description": "Mid Tier Math Support for WikiToLearn",
     "name": "wikitolearn-math-midtier",
-    "project_path": "playground/www/wikitolearn-math-midtier",
+    "project_path": "www/wikitolearn-math-midtier",
     "repo_path": "unmaintained/wikitolearn-math-midtier"
   },
   "wikitolearn-media-midtier": {
     "description": "Mid Tier Media Support for WikiToLearn",
     "name": "wikitolearn-media-midtier",
-    "project_path": "playground/www/wikitolearn-media-midtier",
+    "project_path": "www/wikitolearn-media-midtier",
     "repo_path": "unmaintained/wikitolearn-media-midtier"
   },
   "wikitolearn-offline-extension": {
     "description": "OfflineExtension is an extension for WikiToLearn that will add offline support to the current Wiki Editor.",
     "name": "wikitolearn-offline-extension",
-    "project_path": "playground/www/wikitolearn-offline-extension",
+    "project_path": "www/wikitolearn-offline-extension",
     "repo_path": "unmaintained/wikitolearn-offline-extension"
   },
   "wikitolearn-pages-backend": {
     "description": "Pages Backend for WikiToLearn",
     "name": "wikitolearn-pages-backend",
-    "project_path": "playground/www/wikitolearn-pages-backend",
+    "project_path": "www/wikitolearn-pages-backend",
     "repo_path": "unmaintained/wikitolearn-pages-backend"
   },
   "wikitolearn-pdf-backend": {
     "description": "PDF Backend for WikiToLearn",
     "name": "wikitolearn-pdf-backend",
-    "project_path": "playground/www/wikitolearn-pdf-backend",
+    "project_path": "www/wikitolearn-pdf-backend",
     "repo_path": "unmaintained/wikitolearn-pdf-backend"
   },
   "wikitolearn-pwa-gateway": {
     "description": "PWA Gateway for WikiToLearn",
     "name": "wikitolearn-pwa-gateway",
-    "project_path": "playground/www/wikitolearn-pwa-gateway",
+    "project_path": "www/wikitolearn-pwa-gateway",
     "repo_path": "unmaintained/wikitolearn-pwa-gateway"
   },
   "wikitolearn-sdk": {
     "description": "SDK for WikiToLearn",
     "name": "wikitolearn-sdk",
-    "project_path": "playground/www/wikitolearn-sdk",
+    "project_path": "www/wikitolearn-sdk",
     "repo_path": "unmaintained/wikitolearn-sdk"
   },
   "wikitolearn-shared-services": {
     "description": "Shared Services for WikiToLearn",
     "name": "wikitolearn-shared-services",
-    "project_path": "playground/www/wikitolearn-shared-services",
+    "project_path": "www/wikitolearn-shared-services",
     "repo_path": "unmaintained/wikitolearn-shared-services"
   },
   "wikitolearn-shibboleth-discovery": {
     "description": "Shibboleth discovery support for WikiToLearn",
     "name": "wikitolearn-shibboleth-discovery",
-    "project_path": "playground/www/wikitolearn-shibboleth-discovery",
+    "project_path": "www/wikitolearn-shibboleth-discovery",
     "repo_path": "unmaintained/wikitolearn-shibboleth-discovery"
   },
   "wikitolearn-translation": {
     "description": "Translation Support for WikiToLearn",
     "name": "wikitolearn-translation",
-    "project_path": "playground/www/wikitolearn-translation",
+    "project_path": "www/wikitolearn-translation",
     "repo_path": "unmaintained/wikitolearn-translation"
   },
   "xbuilder": {
@@ -8216,13 +8240,13 @@
   "xdg-desktop-portal-kde": {
     "description": "A backend implementation for xdg-desktop-portal that is using Qt/KDE",
     "name": "xdg-desktop-portal-kde",
-    "project_path": "kde/workspace/xdg-desktop-portal-kde",
+    "project_path": "workspace/xdg-desktop-portal-kde",
     "repo_path": "plasma/xdg-desktop-portal-kde"
   },
   "xdg-portal-test-kde": {
     "description": "Test application for Flatpak portals and Qt Flatpak platform plugin",
     "name": "xdg-portal-test-kde",
-    "project_path": "playground/base/xdg-portal-test-kde",
+    "project_path": "base/xdg-portal-test-kde",
     "repo_path": "libraries/xdg-portal-test-kde"
   },
   "xsettings-kde": {
@@ -8240,55 +8264,55 @@
   "xwaylandvideobridge": {
     "description": "Utility to allow streaming Wayland windows to X applications",
     "name": "xwaylandvideobridge",
-    "project_path": "playground/system/xwaylandvideobridge",
+    "project_path": "system/xwaylandvideobridge",
     "repo_path": "system/xwaylandvideobridge"
   },
   "yakuake": {
     "description": "Drop-down terminal emulator based on Konsole technologies",
     "name": "yakuake",
-    "project_path": "kde/applications/yakuake",
+    "project_path": "applications/yakuake",
     "repo_path": "utilities/yakuake"
   },
   "yocto-manifest": {
     "description": "Tracking of Yocto meta-layers for use with KDE",
     "name": "yocto-manifest",
-    "project_path": "playground/packaging/yocto-manifest",
+    "project_path": "packaging/yocto-manifest",
     "repo_path": "packaging/yocto-manifest"
   },
   "yocto-meta-kde": {
     "description": "Yocto packaging metadata for KDE projects",
     "name": "yocto-meta-kde",
-    "project_path": "playground/packaging/yocto-meta-kde",
+    "project_path": "packaging/yocto-meta-kde",
     "repo_path": "packaging/yocto-meta-kde"
   },
   "yocto-meta-kde-demo": {
     "description": "Yocto Demo Image for KDE projects",
     "name": "yocto-meta-kde-demo",
-    "project_path": "playground/packaging/yocto-meta-kde-demo",
+    "project_path": "packaging/yocto-meta-kde-demo",
     "repo_path": "packaging/yocto-meta-kde-demo"
   },
   "yocto-meta-kf5": {
     "description": "Yocto packaging metadata for KDE Frameworks",
     "name": "yocto-meta-kf5",
-    "project_path": "playground/packaging/yocto-meta-kf5",
+    "project_path": "packaging/yocto-meta-kf5",
     "repo_path": "packaging/yocto-meta-kf5"
   },
   "yocto-meta-kf6": {
     "description": "Yocto packaging metadata for KDE Frameworks 6",
     "name": "yocto-meta-kf6",
-    "project_path": "playground/packaging/yocto-meta-kf6",
+    "project_path": "packaging/yocto-meta-kf6",
     "repo_path": "packaging/yocto-meta-kf6"
   },
   "youtube-voice-application": {
     "description": "Youtube video player voice application and mycroft skill for Plasma Bigscreen",
     "name": "youtube-voice-application",
-    "project_path": "playground/utils/youtube-voice-application",
+    "project_path": "utils/youtube-voice-application",
     "repo_path": "plasma-bigscreen/youtube-voice-application"
   },
   "zanshin": {
     "description": "Getting Things Done application which aims at getting your mind like water",
     "name": "zanshin",
-    "project_path": "kde/pim/zanshin",
+    "project_path": "pim/zanshin",
     "repo_path": "pim/zanshin"
   },
   "zxing-cpp": {
diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 63ed89d3a29b..02885eb947ff 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -56,6 +56,7 @@ let
 
       # FIXME: typo lol
       "ICS" = lib.licenses.isc;
+      "BSD-2-Clauses" = lib.licenses.bsd2;
       "BSD-3-clause" = lib.licenses.bsd3;
       "BSD-3-Clauses" = lib.licenses.bsd3;
 
