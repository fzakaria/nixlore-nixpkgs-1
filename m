From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Continue to unship knotes
Date: Sun, 22 Dec 2024 16:28:13 +0000
Message-ID: <367400.patch.a76ab407bf2d@nixpkgs.nixlore.dev>
In-Reply-To: <367400@nixpkgs.nixlore.dev>
References: <367400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367400/commits/a76ab407bf2d600709db2dedfd460900d7b719f3
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/knotes.nix  | 85 -------------------------------
 pkgs/applications/kde/kontact.nix |  2 -
 pkgs/kde/generated/projects.json  |  6 ---
 3 files changed, 93 deletions(-)
 delete mode 100644 pkgs/applications/kde/knotes.nix

diff --git a/pkgs/applications/kde/knotes.nix b/pkgs/applications/kde/knotes.nix
deleted file mode 100644
index cf8bf1658bb7..000000000000
--- a/pkgs/applications/kde/knotes.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  extra-cmake-modules,
-  kdoctools,
-  kcompletion,
-  kconfig,
-  kconfigwidgets,
-  kcoreaddons,
-  kcrash,
-  kdbusaddons,
-  kdnssd,
-  kglobalaccel,
-  kiconthemes,
-  kitemmodels,
-  kitemviews,
-  kcmutils,
-  knewstuff,
-  knotifications,
-  knotifyconfig,
-  kparts,
-  ktextwidgets,
-  kwidgetsaddons,
-  kwindowsystem,
-  grantlee,
-  grantleetheme,
-  qtx11extras,
-  akonadi,
-  akonadi-notes,
-  akonadi-search,
-  kcalutils,
-  kontactinterface,
-  libkdepim,
-  kmime,
-  pimcommon,
-  kpimtextedit,
-  kcalendarcore,
-}:
-
-mkDerivation {
-  pname = "knotes";
-  nativeBuildInputs = [
-    extra-cmake-modules
-    kdoctools
-  ];
-  buildInputs = [
-    kcompletion
-    kconfig
-    kconfigwidgets
-    kcoreaddons
-    kcrash
-    kdbusaddons
-    kdnssd
-    kglobalaccel
-    kiconthemes
-    kitemmodels
-    kitemviews
-    kcmutils
-    knewstuff
-    knotifications
-    knotifyconfig
-    kparts
-    ktextwidgets
-    kwidgetsaddons
-    kwindowsystem
-    grantlee
-    grantleetheme
-    qtx11extras
-    akonadi
-    akonadi-notes
-    kcalutils
-    kontactinterface
-    libkdepim
-    kmime
-    pimcommon
-    kpimtextedit
-    akonadi-search
-    kcalendarcore
-  ];
-  meta = with lib; {
-    homepage = "https://apps.kde.org/knotes/";
-    description = "Popup notes";
-    license = licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/applications/kde/kontact.nix b/pkgs/applications/kde/kontact.nix
index 7923157c96f4..0625b7b5ea0b 100644
--- a/pkgs/applications/kde/kontact.nix
+++ b/pkgs/applications/kde/kontact.nix
@@ -20,7 +20,6 @@
   akregator,
   kaddressbook,
   kmail,
-  knotes,
   korganizer,
   zanshin,
 }:
@@ -59,7 +58,6 @@ mkDerivation {
     akregator
     kaddressbook
     kmail
-    knotes
     korganizer
     zanshin
   ];
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index 6bbdc87b3ef2..240b97f6b81e 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -3077,12 +3077,6 @@
     "project_path": "playground/office/knipptasch",
     "repo_path": "office/knipptasch"
   },
-  "knotes": {
-    "description": "Note-taking application",
-    "name": "knotes",
-    "project_path": "kde/pim/knotes",
-    "repo_path": "pim/knotes"
-  },
   "knotifications": {
     "description": "KNotifications",
     "name": "knotifications",
