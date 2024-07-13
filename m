From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages: Frameworks 6.3.0 -> 6.4.0
Date: Sat, 13 Jul 2024 10:39:16 +0000
Message-ID: <326789.patch.45cd7d5ab6cc@nixpkgs.nixlore.dev>
In-Reply-To: <326789@nixpkgs.nixlore.dev>
References: <326789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326789/commits/45cd7d5ab6cc6b4c5a678c4297f62d43dba9a6d9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kcalendarcore/default.nix |   3 +-
 pkgs/kde/frameworks/kio/default.nix           |   3 -
 .../kio/early-resolve-executables.diff        |  13 -
 pkgs/kde/frameworks/ksvg/default.nix          |  10 -
 pkgs/kde/generated/sources/frameworks.json    | 432 +++++++++---------
 5 files changed, 218 insertions(+), 243 deletions(-)
 delete mode 100644 pkgs/kde/frameworks/kio/early-resolve-executables.diff

diff --git a/pkgs/kde/frameworks/kcalendarcore/default.nix b/pkgs/kde/frameworks/kcalendarcore/default.nix
index c80117749e11..0e9802e5aa22 100644
--- a/pkgs/kde/frameworks/kcalendarcore/default.nix
+++ b/pkgs/kde/frameworks/kcalendarcore/default.nix
@@ -1,9 +1,10 @@
 {
   mkKdeDerivation,
+  qtdeclarative,
   libical,
 }:
 mkKdeDerivation {
   pname = "kcalendarcore";
 
-  extraBuildInputs = [libical];
+  extraBuildInputs = [qtdeclarative libical];
 }
diff --git a/pkgs/kde/frameworks/kio/default.nix b/pkgs/kde/frameworks/kio/default.nix
index 6d5ba811a518..98d7a12f00b7 100644
--- a/pkgs/kde/frameworks/kio/default.nix
+++ b/pkgs/kde/frameworks/kio/default.nix
@@ -11,9 +11,6 @@ mkKdeDerivation {
   patches = [
     # Remove hardcoded smbd search path
     ./0001-Remove-impure-smbd-search-path.patch
-    # When running a process through systemd, resolve the full path ourselves
-    ./early-resolve-executables.diff
-    # FIXME(later): discuss with upstream?
   ];
 
   extraBuildInputs = [qt5compat qttools acl attr];
diff --git a/pkgs/kde/frameworks/kio/early-resolve-executables.diff b/pkgs/kde/frameworks/kio/early-resolve-executables.diff
deleted file mode 100644
index d11a6a0dbeee..000000000000
--- a/pkgs/kde/frameworks/kio/early-resolve-executables.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/gui/systemd/systemdprocessrunner.cpp b/src/gui/systemd/systemdprocessrunner.cpp
-index afe3e2c69..5e5ee012d 100644
---- a/src/gui/systemd/systemdprocessrunner.cpp
-+++ b/src/gui/systemd/systemdprocessrunner.cpp
-@@ -128,7 +128,7 @@ void SystemdProcessRunner::startProcess()
-                                               // so we can be notified (see https://github.com/systemd/systemd/pull/3984)
-             {QStringLiteral("Environment"), m_process->environment()},
-             {QStringLiteral("WorkingDirectory"), m_process->workingDirectory()},
--            {QStringLiteral("ExecStart"), QVariant::fromValue(ExecCommandList{{m_process->program().first(), m_process->program(), false}})},
-+            {QStringLiteral("ExecStart"), QVariant::fromValue(ExecCommandList{{QStandardPaths::findExecutable(m_process->program().first()), m_process->program(), false}})},
-         },
-         {} // aux is currently unused and should be passed as empty array.
-     );
diff --git a/pkgs/kde/frameworks/ksvg/default.nix b/pkgs/kde/frameworks/ksvg/default.nix
index 0aa6053f0097..82dbce5c0829 100644
--- a/pkgs/kde/frameworks/ksvg/default.nix
+++ b/pkgs/kde/frameworks/ksvg/default.nix
@@ -2,19 +2,9 @@
   mkKdeDerivation,
   qtdeclarative,
   qtsvg,
-  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "ksvg";
 
-  patches = [
-    # Backport patch for SVG rendering glitches with fractional scale
-    # FIXME: remove in 6.4
-    (fetchpatch {
-      url = "https://invent.kde.org/frameworks/ksvg/-/commit/74f9f9cbd226407f8cde08c5cd5a711444e2775d.patch";
-      hash = "sha256-i4Wcvo0CkpN2qdlTesnzUyd0mzG1VKbycP5Pd1rHPVg=";
-    })
-  ];
-
   extraBuildInputs = [qtdeclarative qtsvg];
 }
diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index 0eee0ca863f2..09b895f6eac1 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,362 +1,362 @@
 {
   "attica": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/attica-6.3.0.tar.xz",
-    "hash": "sha256-q686EToALV2ENaOnUCD5jFdCkNLFUqXyVikdBBjMWe0="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/attica-6.4.0.tar.xz",
+    "hash": "sha256-w/ZuLALvMT+iQPWqv7ytOWn9/HiMlgTRz35OCJP7V0A="
   },
   "baloo": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/baloo-6.3.0.tar.xz",
-    "hash": "sha256-h6+W5Y2TA0eeYot8gBZlYxtuVpjhupUm9BXPbzdVoGQ="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/baloo-6.4.0.tar.xz",
+    "hash": "sha256-B0dK6ixAek+wHNJkBYmpPouq2wT4uhmubY9AKTxMRpk="
   },
   "bluez-qt": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/bluez-qt-6.3.0.tar.xz",
-    "hash": "sha256-O2i4P64QMthCE2krDJCPD9V8r+VxdcYrbOW4m8HUotw="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/bluez-qt-6.4.0.tar.xz",
+    "hash": "sha256-0tCu6fQrUBwAcRVlwuvofGCK5MB4bZAThvxVxlA5sWs="
   },
   "breeze-icons": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/breeze-icons-6.3.0.tar.xz",
-    "hash": "sha256-ZyZjePLX2/E9xPaR3kPzC1rKTkozNun2Dw77oqR05iY="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/breeze-icons-6.4.0.tar.xz",
+    "hash": "sha256-a2wMguG9ogI67q4jWXZSKkIJ73YYGSiwUpSKdr4fGgA="
   },
   "extra-cmake-modules": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/extra-cmake-modules-6.3.0.tar.xz",
-    "hash": "sha256-E2j4+6lcR1pAnv8F94uvSczSZViJ0elJAr/Ihnha+Bg="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/extra-cmake-modules-6.4.0.tar.xz",
+    "hash": "sha256-ztPyB0HdrSQYXcEoCgwNkXG6JQj4R2JBfXSAhWEpWt0="
   },
   "frameworkintegration": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/frameworkintegration-6.3.0.tar.xz",
-    "hash": "sha256-lHAFUbM3P3krJ+psowE8e9qPa2MmC5GLPB7sDYOtTH8="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/frameworkintegration-6.4.0.tar.xz",
+    "hash": "sha256-RoLRXDouSXhe2o9sMJ5fMNgv9qW8w5IoVEN0xkGZ73E="
   },
   "kapidox": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kapidox-6.3.0.tar.xz",
-    "hash": "sha256-IdOcUzG1kjkgtrs+08ZQIaZiUPivkSVWTLkJQwAy104="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kapidox-6.4.0.tar.xz",
+    "hash": "sha256-HGDRJ4pajH/UtlRVCpRzM3jpLcCrElD6/fojICaE+yM="
   },
   "karchive": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/karchive-6.3.0.tar.xz",
-    "hash": "sha256-J4B/Vwdmj5qkHImOupAZijCDV3/aufR1GgL+/mNnTik="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/karchive-6.4.0.tar.xz",
+    "hash": "sha256-vOTQY4SWDGx8GMhpCLLXTBjYYAgWxvFcKSAwOkgG2rs="
   },
   "kauth": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kauth-6.3.0.tar.xz",
-    "hash": "sha256-6882gW/4JqLPs+0KDTdG19qaI/eZAexDt6TnsVavM7U="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kauth-6.4.0.tar.xz",
+    "hash": "sha256-BZjiBd7cZwrzoHe6AhEKRNsvnV5V31ADsPwkkKwv8c4="
   },
   "kbookmarks": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kbookmarks-6.3.0.tar.xz",
-    "hash": "sha256-8HidqquGsMJFGpHiEyfyC/HSAEkc93RK+TwmKqds/qE="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kbookmarks-6.4.0.tar.xz",
+    "hash": "sha256-E8crDEfjM62mCkZlr3gpkQ9cg91u1XeJ+jIpymitMoA="
   },
   "kcalendarcore": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kcalendarcore-6.3.0.tar.xz",
-    "hash": "sha256-zd92tgTLXiYyB4H3bKDKuo4j5lMmPSoglekbKIoWE/s="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kcalendarcore-6.4.0.tar.xz",
+    "hash": "sha256-YDWbHtMxYRP/A5jD//yESTmAdZf30aszF7Y0uYW9qlc="
   },
   "kcmutils": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kcmutils-6.3.0.tar.xz",
-    "hash": "sha256-mZiwjOQjyeWc3MEmp0dTWaDE++awQA9EQQyKXLaSjkA="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kcmutils-6.4.0.tar.xz",
+    "hash": "sha256-WbEpP/5nE0zrow+3znQYicVPha0MkNFVaIvdDfyPMb4="
   },
   "kcodecs": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kcodecs-6.3.0.tar.xz",
-    "hash": "sha256-aQJTGvw9R9VD/rlxwrwEkBryZeZzCkd69EAAc7Iuxuw="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kcodecs-6.4.0.tar.xz",
+    "hash": "sha256-LKPnBjToEW3TJgHFUeCSz5lB6h0ZrlAe7Z5Ud+KYv9Q="
   },
   "kcolorscheme": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kcolorscheme-6.3.0.tar.xz",
-    "hash": "sha256-MRcwvc+BAJ9aeWlPE1qTBApKg6ZsuULZYX/NaXYEkDU="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kcolorscheme-6.4.0.tar.xz",
+    "hash": "sha256-XHSvR2s2/JmyRtF/ow+Mm5SA95J3+gd5COdaj8Fxgow="
   },
   "kcompletion": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kcompletion-6.3.0.tar.xz",
-    "hash": "sha256-PwJ6xr0oXQQKUDjDGxDjBr0ssJnTluiFNs0UnojucS4="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kcompletion-6.4.0.tar.xz",
+    "hash": "sha256-8I4q9QRqe6WjJOR1qfEHKUs7g+ReFNcOQi+Z3aFFnVE="
   },
   "kconfig": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kconfig-6.3.0.tar.xz",
-    "hash": "sha256-jYCar3tRUezXl8YBx/JwG8Qmtm1DG1IGnH/ztAAteXk="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kconfig-6.4.0.tar.xz",
+    "hash": "sha256-+7PQb95OoZlVz9vLzsA954pG+MIo9B1OeqbOuI3BFt0="
   },
   "kconfigwidgets": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kconfigwidgets-6.3.0.tar.xz",
-    "hash": "sha256-ushmabg8OfoNPUWAQgLtbbWqSO3GtNF3xXKiIU0mIJA="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kconfigwidgets-6.4.0.tar.xz",
+    "hash": "sha256-mPfp4RVX0tHbWXEQUqO0y0+FcjFu/2QhRZuQtdQ5OYM="
   },
   "kcontacts": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kcontacts-6.3.0.tar.xz",
-    "hash": "sha256-IptbF5fNx/rrIn9xXIbt7o6EZPQLJHQyr5CeOz0wsQc="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kcontacts-6.4.0.tar.xz",
+    "hash": "sha256-ubctO9GmTAAWtxIueeZXNYIm0jn68xaZ1nANleUr1Z0="
   },
   "kcoreaddons": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kcoreaddons-6.3.0.tar.xz",
-    "hash": "sha256-uLuTusKhF1/2BYP2/KFLhwfrh47v4HQSF0GzyFzFx1Y="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kcoreaddons-6.4.0.tar.xz",
+    "hash": "sha256-xc0yE1C8oRk9DOhsjt5wxpAqK6A8V3Y3tKpTf82M4rg="
   },
   "kcrash": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kcrash-6.3.0.tar.xz",
-    "hash": "sha256-ZcZ6D+m42ifQ7+ikThajSOf2ArKVEQYvJjtVXr6kj0E="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kcrash-6.4.0.tar.xz",
+    "hash": "sha256-ARIVvJUqQwwdCTsL9c2tcFfJqQmNhhFuacbdEABWdpc="
   },
   "kdav": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kdav-6.3.0.tar.xz",
-    "hash": "sha256-sJKpGeglU5mVeNsQKPaOv+bLXx2hKXIvLGpmLQ23Kbk="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kdav-6.4.0.tar.xz",
+    "hash": "sha256-z0KJNRWJhEQ/wHNiUs8ucXBlt2py5qQoZMDb51gQOOw="
   },
   "kdbusaddons": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kdbusaddons-6.3.0.tar.xz",
-    "hash": "sha256-fi2Jme8JUTqqQgAKy1NpsgPNWXcwj254kc3mqNRCIAI="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kdbusaddons-6.4.0.tar.xz",
+    "hash": "sha256-IS+mvkGUqBnw+0jzxv0rWIRrqRFhK3PpfcfpD2EEyYc="
   },
   "kdeclarative": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kdeclarative-6.3.0.tar.xz",
-    "hash": "sha256-gH2DxId1ntVAhc5RSoD7OuzqBO+Y7g6jBmaPttWkbc4="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kdeclarative-6.4.0.tar.xz",
+    "hash": "sha256-u0e1IaTIQ/az3njUb+Qw3hWIZZjG2J05vZHHZ/QPaoU="
   },
   "kded": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kded-6.3.0.tar.xz",
-    "hash": "sha256-1LPlXLoRtroS33o6uVjmNxMEmaNPzDuRihyrfeYjXkg="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kded-6.4.0.tar.xz",
+    "hash": "sha256-vlriHPm0Nur+ScqL51AlmJncgDUBxH7kNtja1tM7+5w="
   },
   "kdesu": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kdesu-6.3.0.tar.xz",
-    "hash": "sha256-o5kFoYEzR3d5B2IgY/w9UVogw7baD+R5qmFzQSap594="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kdesu-6.4.0.tar.xz",
+    "hash": "sha256-8nrlh+tfk7sYkLQU7j62OyVAT5b229AEhCa2DgrKy1o="
   },
   "kdnssd": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kdnssd-6.3.0.tar.xz",
-    "hash": "sha256-Zx1I0t4al0tXDrT19vagOHX6Fx6t50uBOWpLtHS5cSo="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kdnssd-6.4.0.tar.xz",
+    "hash": "sha256-C8Y5pBs77t7NCQDKp1f/hk4pNX41gvkVAJK+DlVYzBI="
   },
   "kdoctools": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kdoctools-6.3.0.tar.xz",
-    "hash": "sha256-S1DtFbnb0IpbN5vTLtG0fugJcau+DHolcLdJpmXHhUo="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kdoctools-6.4.0.tar.xz",
+    "hash": "sha256-Y+ES+QcRjK/UWEzo6zFJ01V6f56aQAXRDEDMz0bSTcI="
   },
   "kfilemetadata": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kfilemetadata-6.3.0.tar.xz",
-    "hash": "sha256-vYjjeIYaA62pnGmEGoH87v090iAUUAf7/pETJwt9YIg="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kfilemetadata-6.4.0.tar.xz",
+    "hash": "sha256-Rf9DMFS+TF7xSiqoQjc8BnnWMqrP23jfupifc4jExe0="
   },
   "kglobalaccel": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kglobalaccel-6.3.0.tar.xz",
-    "hash": "sha256-wIIGyjnbEieiqKPIwGki1ZCIMMttUu8hLLWXuMcCnfE="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kglobalaccel-6.4.0.tar.xz",
+    "hash": "sha256-DWonS+OJG5yt9l48H8fJV1tuaLU3OIj1T52J35HNqKY="
   },
   "kguiaddons": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kguiaddons-6.3.0.tar.xz",
-    "hash": "sha256-4VGbH8Aew3McKSa2mu56MsE+D5IXiDT+9ISsN9XcMgE="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kguiaddons-6.4.0.tar.xz",
+    "hash": "sha256-4cJd8LgJW+JJfSBB5xzIQ+r3WmcH9lsc10OG/jJizxE="
   },
   "kholidays": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kholidays-6.3.0.tar.xz",
-    "hash": "sha256-n5nhGMc9odU4Bcs47odhFdda1etfsQijjmrogOfPrF4="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kholidays-6.4.0.tar.xz",
+    "hash": "sha256-EgD6tr0VRvAWaIWX7vbBDJSPmZ1O6rHo6qyjRczSrc0="
   },
   "ki18n": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/ki18n-6.3.0.tar.xz",
-    "hash": "sha256-TZU0HrogcP7DkBOW6wpo9KhCMzfeXqI/uGsOpwyVcoI="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/ki18n-6.4.0.tar.xz",
+    "hash": "sha256-wGnlWeOjEb+XfxNtd3MsXz5CU3Ut7/m6mZpqjXtK4lU="
   },
   "kiconthemes": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kiconthemes-6.3.0.tar.xz",
-    "hash": "sha256-lFOUr8n4IHkkvwf5pt477n/NUjvOh+AATWJ2erN8wwM="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kiconthemes-6.4.0.tar.xz",
+    "hash": "sha256-1aUsM47D96ke2MVSgw3WiL3wQGUa0sSnlMGO7ksWH0c="
   },
   "kidletime": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kidletime-6.3.0.tar.xz",
-    "hash": "sha256-zY9nfM5nODQriIF9DnwYA0YPAOQJ1zDFrg6jOxQmRy0="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kidletime-6.4.0.tar.xz",
+    "hash": "sha256-Ti4EVagD3tK+501XNwHS2VNZ6u0veWTyMKQOMFioTCw="
   },
   "kimageformats": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kimageformats-6.3.0.tar.xz",
-    "hash": "sha256-DtQHcb017VOvfEpSFhEb7ygidbLrOErgB2yRfbIMEhA="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kimageformats-6.4.0.tar.xz",
+    "hash": "sha256-/XvauI57zMszOHnrKN7fNYQsEQwFf/TH0/p3cI5UEpY="
   },
   "kio": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kio-6.3.0.tar.xz",
-    "hash": "sha256-OeGvsyQGlgVgnGDB1GONqIbev2FZF5UhFntRWdeaBEg="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kio-6.4.0.tar.xz",
+    "hash": "sha256-X6Ax87l+lu0ii3xCyWJenz5Ud+TKLVprov8dLY10B10="
   },
   "kirigami": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kirigami-6.3.0.tar.xz",
-    "hash": "sha256-28v6oFs3wDUB/o9N+vkvb3v5uHG40oiXNjpWeNyyOVs="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kirigami-6.4.0.tar.xz",
+    "hash": "sha256-7KIM2c5y0O61e9X7o5TyDYO7RhKsSkwj+4ynSpMYjDc="
   },
   "kitemmodels": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kitemmodels-6.3.0.tar.xz",
-    "hash": "sha256-s6mE+2KRnB+Ls/t3ouIH5RpS9cWWQV6p/I/6YYtWrLo="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kitemmodels-6.4.0.tar.xz",
+    "hash": "sha256-lggxLFVkJ5tiTEll++GYv7LSaASpFc9RpGjjG7mYLWE="
   },
   "kitemviews": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kitemviews-6.3.0.tar.xz",
-    "hash": "sha256-2GV9FVYRYxg0qACm+wqsEQtrqkQ13gD71gSL2fGi1C8="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kitemviews-6.4.0.tar.xz",
+    "hash": "sha256-QoC5vNxSeXmzZO0SLRUudZUf94/YAdRszOLeZgjVZEA="
   },
   "kjobwidgets": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kjobwidgets-6.3.0.tar.xz",
-    "hash": "sha256-X+4tS5R5+sdEInkMPqKxRktK4/EDR/xgOkHYsWfxCNg="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kjobwidgets-6.4.0.tar.xz",
+    "hash": "sha256-ImIaUsxpUypUlcfoVJ0mrx3dO4Uy6aoNPBCJUBFN1WU="
   },
   "knewstuff": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/knewstuff-6.3.0.tar.xz",
-    "hash": "sha256-oW0Wsi6Uy1FZo7GgccV4VynjBSuvnjPyqwILkDLZZ9c="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/knewstuff-6.4.0.tar.xz",
+    "hash": "sha256-rvb1CFrewx3Anwc/OISTUVb3+SdsyOehsdhGw5zYEm8="
   },
   "knotifications": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/knotifications-6.3.0.tar.xz",
-    "hash": "sha256-zO08GjeV/tyQ3GKMazz/8G0ZTsz9yiewWTj16UHMeHc="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/knotifications-6.4.0.tar.xz",
+    "hash": "sha256-d+m2gAZtxJyNXiOsYpH7ugUyjdoyfVw0yjFB4f/rJdw="
   },
   "knotifyconfig": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/knotifyconfig-6.3.0.tar.xz",
-    "hash": "sha256-6/JvXlHlPq2xLpqFiq6dVQhdIzwfVDh5B2RSrCkAUl0="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/knotifyconfig-6.4.0.tar.xz",
+    "hash": "sha256-2O9BS2jAmmSfL4nULRQrB5Z85Ze2b7s/hd0CIjw88ng="
   },
   "kpackage": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kpackage-6.3.0.tar.xz",
-    "hash": "sha256-gR1oCeCRweqqB8r+rMhusj+lXtA4+PGpPSWeVzRRC00="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kpackage-6.4.0.tar.xz",
+    "hash": "sha256-ukoWq7e9UnxC0SxXYx5ReLj9D/vwHM93WKDrarGtwAg="
   },
   "kparts": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kparts-6.3.0.tar.xz",
-    "hash": "sha256-QvwnZnP0mYidVxPYqcBhx/enaIUUHyFNfxL55YylBAA="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kparts-6.4.0.tar.xz",
+    "hash": "sha256-/zDFHTt8Y/lUIPqvfJphrTprWTcyiky9Vq1SWwIemY0="
   },
   "kpeople": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kpeople-6.3.0.tar.xz",
-    "hash": "sha256-ln+Xnlas31RhmMGVDlVGY8ljruxW4gQFYHh4KUdyMD4="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kpeople-6.4.0.tar.xz",
+    "hash": "sha256-ShOFt/yi+oBO16ARH5xsWiW6mMe/gR51wb8d0/tHKWQ="
   },
   "kplotting": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kplotting-6.3.0.tar.xz",
-    "hash": "sha256-+Of6NH0Oa6uSTzNHcW61zEaLlrKWtSl005LfAw26lSE="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kplotting-6.4.0.tar.xz",
+    "hash": "sha256-T5x3DIFHSPl6HRTg7JxFLy5AZXT7UahecYJO6Bpx/Hc="
   },
   "kpty": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kpty-6.3.0.tar.xz",
-    "hash": "sha256-Y6SbOZhKwYx5cAytT4+Dy60tAGgBNm3GsQQppuANoKY="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kpty-6.4.0.tar.xz",
+    "hash": "sha256-aGJnidy3nZ/Rs6TFUBZ0cmAIW6TGj3tAil8dGQzKRiM="
   },
   "kquickcharts": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kquickcharts-6.3.0.tar.xz",
-    "hash": "sha256-JQ5SKt+/SLPydj9Ow3iiAzehyi5bDizYs2Fdej/tj8c="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kquickcharts-6.4.0.tar.xz",
+    "hash": "sha256-pBYpyu84d84DxznAlQ8JSJD1sqIKBB3TOL3rJAxkAd4="
   },
   "krunner": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/krunner-6.3.0.tar.xz",
-    "hash": "sha256-bKb+Scm8DZ2jOV25k7+yjVAQvL14sJhGJYGdHTYx5CU="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/krunner-6.4.0.tar.xz",
+    "hash": "sha256-qsSY8dMTv8GoOI/0dhfmjFBBPaFadEo4oFxHM3gxb7w="
   },
   "kservice": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kservice-6.3.0.tar.xz",
-    "hash": "sha256-oFZNYsHg8ik7Dcs5z4FMKFYREkK4Yhsz9Spw/aGo/lQ="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kservice-6.4.0.tar.xz",
+    "hash": "sha256-zbnX48b/o/faj/M6ez7Lle+EUb3vuXvLeUUvoD59ih8="
   },
   "kstatusnotifieritem": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kstatusnotifieritem-6.3.0.tar.xz",
-    "hash": "sha256-zh8uM9Db6BpI8AQJd7e3qnI09qADFz45Wz3l14M5jNg="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kstatusnotifieritem-6.4.0.tar.xz",
+    "hash": "sha256-MnkBEXQUgoRK4ZAcN9tWg0bvwq5o9xLOzGuaXBy6gbk="
   },
   "ksvg": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/ksvg-6.3.0.tar.xz",
-    "hash": "sha256-AFTtDAlMYFpxK8n4yMxhx+DT7v4e5QqTkSu9YKbLB9c="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/ksvg-6.4.0.tar.xz",
+    "hash": "sha256-M5HHT8MVJuf/JlliLQDpO1zYZnOXYR1WdgYuSzLYZTA="
   },
   "ktexteditor": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/ktexteditor-6.3.0.tar.xz",
-    "hash": "sha256-l52/+usKBBOzdF76GAqgvm4e2L+PWpOCgUmbkx4oN3Y="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/ktexteditor-6.4.0.tar.xz",
+    "hash": "sha256-gl4aeVSdZvIE1Qhp8d+7yKFKuW52s+jD6JmyNu3M1tQ="
   },
   "ktexttemplate": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/ktexttemplate-6.3.0.tar.xz",
-    "hash": "sha256-k1GInFifsvp/M/pvDXSO2+9Ehj/nnrSbEtH6WrNJrp0="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/ktexttemplate-6.4.0.tar.xz",
+    "hash": "sha256-dDAP6A/X0OhySzgdj4hTRdkfR640EAPUZV6CsNq2v5A="
   },
   "ktextwidgets": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/ktextwidgets-6.3.0.tar.xz",
-    "hash": "sha256-np+1rua6VX/1PFv3JsuFUe/EIIA4/aR+5enET9fUOF4="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/ktextwidgets-6.4.0.tar.xz",
+    "hash": "sha256-CLxpRhremUTTXlBV973dUxN3TXpsZyfxKmjljR0/znA="
   },
   "kunitconversion": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kunitconversion-6.3.0.tar.xz",
-    "hash": "sha256-fbP0LdD/PfTrdI7mKIPo8jIDyjLRQ9P6Cd6wZRCVB5s="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kunitconversion-6.4.0.tar.xz",
+    "hash": "sha256-MOlpRny28gyX4mPlOBNx6tRYUXdYEoAiFB1SJypmBHQ="
   },
   "kuserfeedback": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kuserfeedback-6.3.0.tar.xz",
-    "hash": "sha256-P+LON7kqcNYE84+jabX+LqZOJoxIqkUOmXH8hATocAY="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kuserfeedback-6.4.0.tar.xz",
+    "hash": "sha256-TMQsRDPIBEGuwhiDiZgW6BJRjo8sjBDI2K3Z53RTglc="
   },
   "kwallet": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kwallet-6.3.0.tar.xz",
-    "hash": "sha256-7bbrv6PZCGnK38kmbaR6iz1bK1sOSWt0p+pSYjktKt0="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kwallet-6.4.0.tar.xz",
+    "hash": "sha256-sohaCI5fcHVFEcwd2wpDTBpteTnZx3/8NulUg0kfnkA="
   },
   "kwidgetsaddons": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kwidgetsaddons-6.3.0.tar.xz",
-    "hash": "sha256-Dj+fDbmgpq1CPLUP/ooBvrX+74vHhyw1t1dhgOTRhEw="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kwidgetsaddons-6.4.0.tar.xz",
+    "hash": "sha256-/afi6BOi3POjkWUplEmQecCyIsAfYneJeSh8YCo/Db8="
   },
   "kwindowsystem": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kwindowsystem-6.3.0.tar.xz",
-    "hash": "sha256-QOM8WSk0vCdIS5IuPas8n9vgeAY/pbyvKdUNLNjoqrk="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kwindowsystem-6.4.0.tar.xz",
+    "hash": "sha256-xOh0LL3SlNVqaJ1mpzsDpmBwIDesRiQvF8wBsk8BSlk="
   },
   "kxmlgui": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/kxmlgui-6.3.0.tar.xz",
-    "hash": "sha256-InP9susy+MyRUMTLzE99nrLxJo/Lp+Ia3ScQXATnmV4="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/kxmlgui-6.4.0.tar.xz",
+    "hash": "sha256-BJUrx/nq78elXHYtd+ZYiKKnHmONP8cSZXbf5kVWSws="
   },
   "modemmanager-qt": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/modemmanager-qt-6.3.0.tar.xz",
-    "hash": "sha256-nPMCl0aouLN0C8Tek/E4ZkMlx/T+gBfZLjQue8Q+x88="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/modemmanager-qt-6.4.0.tar.xz",
+    "hash": "sha256-8rwqqRa84+pYw43vmEw1+tol6HVq3UABMXgr/GLe7p0="
   },
   "networkmanager-qt": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/networkmanager-qt-6.3.0.tar.xz",
-    "hash": "sha256-DKlqO/ePAzo2vlnHXT1jgrTvE+dTQZ7tE+8uM4IeOeA="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/networkmanager-qt-6.4.0.tar.xz",
+    "hash": "sha256-PSyQXdnHRFxEAj7PBkbdG2/NyDlo9W36diKWsNFelJg="
   },
   "prison": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/prison-6.3.0.tar.xz",
-    "hash": "sha256-dpgHcleHBR5emi9B6395GpzhG+d1p+7/jVJfKni0vEY="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/prison-6.4.0.tar.xz",
+    "hash": "sha256-3W6wtkDgJjaoduafji26QEPI5ESmYw6yBIh1T19X6o0="
   },
   "purpose": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/purpose-6.3.0.tar.xz",
-    "hash": "sha256-vylvZka9z+9K67pNBOwD5+cqVFVSubdlqPv8Yl7m7Bc="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/purpose-6.4.0.tar.xz",
+    "hash": "sha256-MYFp8gFUjqo8inbm6wDZsQ9Rhy1/kcf5dJ/LUYaZ5Q4="
   },
   "qqc2-desktop-style": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/qqc2-desktop-style-6.3.0.tar.xz",
-    "hash": "sha256-nn5pu382RtL8w3okNkxV18l0yDz24tkGo5qKjhTxvLA="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/qqc2-desktop-style-6.4.0.tar.xz",
+    "hash": "sha256-mxMwVmOKEbmYiD7f8NkHjoaMCXJYaL2u6Ocz/eMI8Ps="
   },
   "solid": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/solid-6.3.0.tar.xz",
-    "hash": "sha256-uCGZlZm87gH9GQ29kvLOwx2uFesF21GlvJcMJLJ9k9k="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/solid-6.4.0.tar.xz",
+    "hash": "sha256-Vnk7cdT7n0r47Ir5KTt3fsyv3Br3V/WWJCnwsfk1lcM="
   },
   "sonnet": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/sonnet-6.3.0.tar.xz",
-    "hash": "sha256-a0TdAM6qd8PcnwX4LKI3kc7NiHggiJzfj/wks4SXTH4="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/sonnet-6.4.0.tar.xz",
+    "hash": "sha256-lUIFmJ2l00Q7/CVvizHgXiPv+4NvGBCJTW+5zJ0M3ak="
   },
   "syndication": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/syndication-6.3.0.tar.xz",
-    "hash": "sha256-zfBXwJvjXjmAkEAHKme4Um7mErbYdh+W9hOzUNl5yNQ="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/syndication-6.4.0.tar.xz",
+    "hash": "sha256-1WN+ryVcTT4RB2XS7Vq6BsmUVggB5ObEsGmKzFOVTcs="
   },
   "syntax-highlighting": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/syntax-highlighting-6.3.0.tar.xz",
-    "hash": "sha256-ODAKNclpvvX6NrQ31UNC2goMgFKCpldRm9Ti97Qt+YQ="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/syntax-highlighting-6.4.0.tar.xz",
+    "hash": "sha256-H4Ja+nyglJN/G401euayzTfliszwCSkDQeutoojFFQU="
   },
   "threadweaver": {
-    "version": "6.3.0",
-    "url": "mirror://kde/stable/frameworks/6.3/threadweaver-6.3.0.tar.xz",
-    "hash": "sha256-gSAfj5kY1pZ7dqXIxGhIEonlv1Y1Gz4UDM5TKCH32RM="
+    "version": "6.4.0",
+    "url": "mirror://kde/stable/frameworks/6.4/threadweaver-6.4.0.tar.xz",
+    "hash": "sha256-oxetW04K6N7n/ZUCaj3z9fwcLlOuxtXMut3fx1PClZg="
   }
 }
\ No newline at end of file
