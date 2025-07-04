From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libsForQt5.itinerary: drop
Date: Fri, 04 Jul 2025 21:41:32 +0000
Message-ID: <422533.patch.242a5e4c4f06@nixpkgs.nixlore.dev>
In-Reply-To: <422533@nixpkgs.nixlore.dev>
References: <422533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422533/commits/242a5e4c4f0653d69537025200acca5aa2868dbe
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

itinerary depended on the deprecated libsForQt5.libquotient library.
libquotient removed qt5 support upstream in https://github.com/quotient-im/libQuotient/pull/709.
---
 pkgs/applications/kde/default.nix   |  1 -
 pkgs/applications/kde/itinerary.nix | 73 -----------------------------
 pkgs/applications/kde/srcs.nix      |  8 ----
 pkgs/top-level/aliases.nix          |  1 +
 4 files changed, 1 insertion(+), 82 deletions(-)
 delete mode 100644 pkgs/applications/kde/itinerary.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 8b1896993d3a..1fbe05d197f5 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -108,7 +108,6 @@ let
       grantleetheme = callPackage ./grantleetheme { };
       gwenview = callPackage ./gwenview { };
       incidenceeditor = callPackage ./incidenceeditor.nix { };
-      itinerary = callPackage ./itinerary.nix { };
       juk = callPackage ./juk.nix { };
       kaccounts-integration = callPackage ./kaccounts-integration.nix { };
       kaccounts-providers = callPackage ./kaccounts-providers.nix { };
diff --git a/pkgs/applications/kde/itinerary.nix b/pkgs/applications/kde/itinerary.nix
deleted file mode 100644
index 1fb82cdac64e..000000000000
--- a/pkgs/applications/kde/itinerary.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  extra-cmake-modules,
-  karchive,
-  kcalendarcore,
-  kcontacts,
-  kdbusaddons,
-  kfilemetadata,
-  kholidays,
-  kio,
-  kirigami-addons,
-  kitemmodels,
-  kitinerary,
-  kmime,
-  knotifications,
-  kosmindoormap,
-  kpkpass,
-  kpublictransport,
-  kunitconversion,
-  libquotient,
-  networkmanager-qt,
-  prison,
-  qqc2-desktop-style,
-  qtpositioning,
-  qtquickcontrols2,
-  shared-mime-info,
-}:
-
-mkDerivation {
-  pname = "itinerary";
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    shared-mime-info # for update-mime-database
-  ];
-
-  buildInputs = [
-    karchive
-    kcalendarcore
-    kcontacts
-    kdbusaddons
-    kfilemetadata
-    kholidays
-    kio
-    kirigami-addons
-    kitemmodels
-    kitinerary
-    kmime
-    knotifications
-    kosmindoormap
-    kpkpass
-    kpublictransport
-    kunitconversion
-    libquotient
-    networkmanager-qt
-    prison
-    qqc2-desktop-style
-    qtpositioning
-    qtquickcontrols2
-  ];
-
-  meta.license = with lib.licenses; [
-    asl20
-    bsd3
-    cc0
-    lgpl2Plus
-  ];
-}
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 073d8810c7a4..58f9d0e73b8c 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -331,14 +331,6 @@
       name = "incidenceeditor-23.08.5.tar.xz";
     };
   };
-  itinerary = {
-    version = "23.08.5";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/itinerary-23.08.5.tar.xz";
-      sha256 = "19r7k64a4dalarxm7j2jf2p86cnxqxah0iqj68ibazhl1sdqrqs2";
-      name = "itinerary-23.08.5.tar.xz";
-    };
-  };
   juk = {
     version = "23.08.5";
     src = fetchurl {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5d59ab6d567a..c219fa51eca7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -187,6 +187,7 @@ let
     inherit (libsForQt5)
       sddm
       neochat # added 2025-07-04
+      itinerary # added 2025-07-04
       ;
   };
 
