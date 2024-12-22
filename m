From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] -> 24.12.0
Date: Sun, 22 Dec 2024 16:28:16 +0000
Message-ID: <367400.patch.73afd7f20d38@nixpkgs.nixlore.dev>
In-Reply-To: <367400@nixpkgs.nixlore.dev>
References: <367400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367400/commits/73afd7f20d38128c35fd20cbdd9828cec5aa35a0
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove akonadi-notes
---
 pkgs/applications/kde/akonadi-notes.nix       |   45 -
 pkgs/applications/kde/calendarsupport.nix     |    2 -
 pkgs/applications/kde/default.nix             |    1 -
 pkgs/applications/kde/fetch.sh                |    2 +-
 pkgs/applications/kde/kdepim-addons.nix       |    2 -
 .../kde/kdepim-runtime/default.nix            |    2 -
 pkgs/applications/kde/korganizer.nix          |    2 -
 pkgs/applications/kde/messagelib.nix          |    2 -
 pkgs/applications/kde/pim-data-exporter.nix   |    2 -
 pkgs/applications/kde/srcs.nix                | 2016 +++++++++--------
 pkgs/kde/generated/dependencies.json          |    7 +-
 pkgs/kde/generated/projects.json              |    6 -
 12 files changed, 1014 insertions(+), 1075 deletions(-)
 delete mode 100644 pkgs/applications/kde/akonadi-notes.nix

diff --git a/pkgs/applications/kde/akonadi-notes.nix b/pkgs/applications/kde/akonadi-notes.nix
deleted file mode 100644
index f40d588ff687..000000000000
--- a/pkgs/applications/kde/akonadi-notes.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  kdepimTeam,
-  extra-cmake-modules,
-  kdoctools,
-  akonadi,
-  kcompletion,
-  ki18n,
-  kitemmodels,
-  kmime,
-  kxmlgui,
-}:
-
-mkDerivation {
-  pname = "akonadi-notes";
-  meta = {
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl21Plus
-      fdl12Plus
-    ];
-    maintainers = kdepimTeam;
-  };
-  nativeBuildInputs = [
-    extra-cmake-modules
-    kdoctools
-  ];
-  buildInputs = [
-    akonadi
-    kcompletion
-    ki18n
-    kitemmodels
-    kmime
-    kxmlgui
-  ];
-  outputs = [
-    "out"
-    "dev"
-  ];
-  postInstall = ''
-    # added as an include directory by cmake files and fails to compile if it's missing
-    mkdir -p "$dev/include/KF5"
-  '';
-}
diff --git a/pkgs/applications/kde/calendarsupport.nix b/pkgs/applications/kde/calendarsupport.nix
index f28eb200ce68..2c8cc905aa26 100644
--- a/pkgs/applications/kde/calendarsupport.nix
+++ b/pkgs/applications/kde/calendarsupport.nix
@@ -7,7 +7,6 @@
   akonadi,
   akonadi-calendar,
   akonadi-mime,
-  akonadi-notes,
   kcalutils,
   kholidays,
   kidentitymanagement,
@@ -33,7 +32,6 @@ mkDerivation {
   buildInputs = [
     akonadi
     akonadi-mime
-    akonadi-notes
     kcalutils
     kholidays
     pimcommon
diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 49660b67e6f0..7948118bfed7 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -68,7 +68,6 @@ let
       akonadi-contacts = callPackage ./akonadi-contacts.nix {};
       akonadi-import-wizard = callPackage ./akonadi-import-wizard.nix {};
       akonadi-mime = callPackage ./akonadi-mime.nix {};
-      akonadi-notes = callPackage ./akonadi-notes.nix {};
       akonadi-search = callPackage ./akonadi-search.nix {};
       akonadiconsole = callPackage ./akonadiconsole.nix {};
       akregator = callPackage ./akregator.nix {};
diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index 0475f7e96e1c..1e913d19fea3 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/release-service/24.08.3/src -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/release-service/24.12.0/src -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/kdepim-addons.nix b/pkgs/applications/kde/kdepim-addons.nix
index e86e774416eb..c4454495dd08 100644
--- a/pkgs/applications/kde/kdepim-addons.nix
+++ b/pkgs/applications/kde/kdepim-addons.nix
@@ -5,7 +5,6 @@
   extra-cmake-modules,
   shared-mime-info,
   akonadi-import-wizard,
-  akonadi-notes,
   calendarsupport,
   eventviews,
   incidenceeditor,
@@ -48,7 +47,6 @@ mkDerivation {
   ];
   buildInputs = [
     akonadi-import-wizard
-    akonadi-notes
     calendarsupport
     eventviews
     incidenceeditor
diff --git a/pkgs/applications/kde/kdepim-runtime/default.nix b/pkgs/applications/kde/kdepim-runtime/default.nix
index 5287737fb4b1..c39e62f5fb42 100644
--- a/pkgs/applications/kde/kdepim-runtime/default.nix
+++ b/pkgs/applications/kde/kdepim-runtime/default.nix
@@ -9,7 +9,6 @@
   akonadi-calendar,
   akonadi-contacts,
   akonadi-mime,
-  akonadi-notes,
   cyrus_sasl,
   kholidays,
   kcalutils,
@@ -54,7 +53,6 @@ mkDerivation {
     akonadi-calendar
     akonadi-contacts
     akonadi-mime
-    akonadi-notes
     kholidays
     kcalutils
     kcontacts
diff --git a/pkgs/applications/kde/korganizer.nix b/pkgs/applications/kde/korganizer.nix
index 811b67345eeb..8cd397002fb8 100644
--- a/pkgs/applications/kde/korganizer.nix
+++ b/pkgs/applications/kde/korganizer.nix
@@ -10,7 +10,6 @@
   knewstuff,
   akonadi-calendar,
   akonadi-contacts,
-  akonadi-notes,
   akonadi-search,
   calendarsupport,
   eventviews,
@@ -51,7 +50,6 @@ mkDerivation {
     knewstuff
     akonadi-calendar
     akonadi-contacts
-    akonadi-notes
     akonadi-search
     calendarsupport
     eventviews
diff --git a/pkgs/applications/kde/messagelib.nix b/pkgs/applications/kde/messagelib.nix
index 8c1e91e9f6f2..3d6370922ab7 100644
--- a/pkgs/applications/kde/messagelib.nix
+++ b/pkgs/applications/kde/messagelib.nix
@@ -6,7 +6,6 @@
   kdoctools,
   akonadi,
   akonadi-mime,
-  akonadi-notes,
   akonadi-search,
   gpgme,
   grantlee,
@@ -49,7 +48,6 @@ mkDerivation {
     kdoctools
   ];
   buildInputs = [
-    akonadi-notes
     akonadi-search
     gpgme
     grantlee
diff --git a/pkgs/applications/kde/pim-data-exporter.nix b/pkgs/applications/kde/pim-data-exporter.nix
index f40365eb36da..2a23fc90c8c8 100644
--- a/pkgs/applications/kde/pim-data-exporter.nix
+++ b/pkgs/applications/kde/pim-data-exporter.nix
@@ -5,7 +5,6 @@
   extra-cmake-modules,
   kdoctools,
   akonadi,
-  akonadi-notes,
   kcalendarcore,
   kcmutils,
   kcrash,
@@ -48,7 +47,6 @@ mkDerivation {
   ];
   buildInputs = [
     akonadi
-    akonadi-notes
     kcalendarcore
     kcmutils
     kcrash
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 48cd59e19b09..91adca66e10d 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -4,2003 +4,2011 @@
 
 {
   accessibility-inspector = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/accessibility-inspector-24.08.3.tar.xz";
-      sha256 = "0gl60zcsh2s7vr84gg85syjh7a4ri4l2kbvlhlsxraril6wfqjla";
-      name = "accessibility-inspector-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/accessibility-inspector-24.12.0.tar.xz";
+      sha256 = "0k37y9zdvr40r9kd61ddfv4gr22h7wy3ya6392f34jfiqkcnwbgy";
+      name = "accessibility-inspector-24.12.0.tar.xz";
     };
   };
   akonadi = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-24.08.3.tar.xz";
-      sha256 = "0ss6zjhcc07aqkvgbh9jniklc69sxa8siv0yxqk6hxf7p1b1qglm";
-      name = "akonadi-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/akonadi-24.12.0.tar.xz";
+      sha256 = "1qls1vzwfk9gr0j8amzyp41c08xha9iz2jzgy159nlph361pawfa";
+      name = "akonadi-24.12.0.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-calendar-24.08.3.tar.xz";
-      sha256 = "069yhxzkqx2zi4p3lj810g3w8r1vllaqpynahr572a1ksjka24sh";
-      name = "akonadi-calendar-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/akonadi-calendar-24.12.0.tar.xz";
+      sha256 = "0sds1sbj7pxhk7rpjsxyi7habdw7grr5yx3n7bzp4dmwc80xd96z";
+      name = "akonadi-calendar-24.12.0.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-calendar-tools-24.08.3.tar.xz";
-      sha256 = "1gqfv994q55ycf6c2ak1384q99xdmjb3v146d29l8xvs9zcyqwzy";
-      name = "akonadi-calendar-tools-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/akonadi-calendar-tools-24.12.0.tar.xz";
+      sha256 = "0h0h3mvql5l6fjs0y3q4mvc1y72l25icyv5wcgh1bi54sz432mgv";
+      name = "akonadi-calendar-tools-24.12.0.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/akonadiconsole-24.08.3.tar.xz";
-      sha256 = "0f6s51p151sjpkkcj6mssfaz0f7j4b4cfkxkw97xjrdx2h49zfxs";
-      name = "akonadiconsole-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/akonadiconsole-24.12.0.tar.xz";
+      sha256 = "07pvq5422k0xaawjrw2dvm2m4kydyf3kr31v94paadhvayipq2mz";
+      name = "akonadiconsole-24.12.0.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-contacts-24.08.3.tar.xz";
-      sha256 = "1jii0lph4fbx23rd0qbhp78qz1wgn2crydhgsb9ghp7qmqfsp0ks";
-      name = "akonadi-contacts-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/akonadi-contacts-24.12.0.tar.xz";
+      sha256 = "1jc1gz220yc1z4dbs3az05dpa7afcprsyzck40plg37bxdjwgwh0";
+      name = "akonadi-contacts-24.12.0.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-import-wizard-24.08.3.tar.xz";
-      sha256 = "0srq3bf003fm86dnr7m64ylfxqwvc3nz6lgjhdysfxmahlli87qh";
-      name = "akonadi-import-wizard-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/akonadi-import-wizard-24.12.0.tar.xz";
+      sha256 = "1a21yrbrb0yghgrp6gyvcka3gjn8rlnf2qzgmwsmvcrafbzxmaz5";
+      name = "akonadi-import-wizard-24.12.0.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-mime-24.08.3.tar.xz";
-      sha256 = "1ykq7inry8ww1iv236r7i5ihcq57psfy8ddqhpkg73yrxbfl8y2b";
-      name = "akonadi-mime-24.08.3.tar.xz";
-    };
-  };
-  akonadi-notes = {
-    version = "24.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-notes-24.08.3.tar.xz";
-      sha256 = "1ppgdwjg9w4igwqf1b0b1xzbc1c4j3z67ha9381ncklpd227nxvq";
-      name = "akonadi-notes-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/akonadi-mime-24.12.0.tar.xz";
+      sha256 = "1jfhnkb1ilxrl39l5qcqnbawvfb03dc3nnv66mdv3vdfsrlpfdd4";
+      name = "akonadi-mime-24.12.0.tar.xz";
     };
   };
   akonadi-search = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-search-24.08.3.tar.xz";
-      sha256 = "0s30x6ys5w5wlw2jw9a84a4myxhikrhw5rmzcy0vxwwmyqgqm6b3";
-      name = "akonadi-search-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/akonadi-search-24.12.0.tar.xz";
+      sha256 = "193z2ny1fxvnsqhs94rxgv92dyh77ad8md0p52vcw8zkqyqvjphl";
+      name = "akonadi-search-24.12.0.tar.xz";
     };
   };
   akregator = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/akregator-24.08.3.tar.xz";
-      sha256 = "06zhbjfng44pgrmmy6kpvj3aqh5cvjmm2rx1ifnvyclv5dqgirkq";
-      name = "akregator-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/akregator-24.12.0.tar.xz";
+      sha256 = "07hc4dqcv6vbb6iq6f29xih8lihm6jmqfgll86fl7jd4g1gmca28";
+      name = "akregator-24.12.0.tar.xz";
     };
   };
   alligator = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/alligator-24.08.3.tar.xz";
-      sha256 = "1c4axssv33mxj7rsqg3k9y97mgnx7nljd6w0j2a3fhk0laj1fgsl";
-      name = "alligator-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/alligator-24.12.0.tar.xz";
+      sha256 = "092yqx0w6rcrc6y5bjn9cfdqamr1l8gvlyws5cp62h8c1wi079xj";
+      name = "alligator-24.12.0.tar.xz";
     };
   };
   analitza = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/analitza-24.08.3.tar.xz";
-      sha256 = "13nnj3yaf357404yp9lbjsj32p97sg6dr9nl64hpqpazx9ip02wz";
-      name = "analitza-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/analitza-24.12.0.tar.xz";
+      sha256 = "0xd5jxq6ldm05f8abqiarmry514j965k6xbzqkhzv86f8y8sxf42";
+      name = "analitza-24.12.0.tar.xz";
     };
   };
   angelfish = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/angelfish-24.08.3.tar.xz";
-      sha256 = "1x5dzvc2l2q1yskz3kfm05irknqr9pb3vrc2zj0djds2x6nv87cf";
-      name = "angelfish-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/angelfish-24.12.0.tar.xz";
+      sha256 = "1jk55qfm7qrad1hllfd1nrdgxm65b58dm0ywdvk8h4r3rhz85gl1";
+      name = "angelfish-24.12.0.tar.xz";
     };
   };
   arianna = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/arianna-24.08.3.tar.xz";
-      sha256 = "0z0vn46z445vd9z3gz5xpbd2ljsdswf0mq8haxy58rhd5l0x4svp";
-      name = "arianna-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/arianna-24.12.0.tar.xz";
+      sha256 = "16jx4j3533msbzj8lhijfrdzmlswqkjcpiqxajwr7kg7i5dq9h9n";
+      name = "arianna-24.12.0.tar.xz";
     };
   };
   ark = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ark-24.08.3.tar.xz";
-      sha256 = "06rj5xh2q2iqnbdi8k4d67wi1kjiiijp8qkjj7wbh4l5pc7i0siw";
-      name = "ark-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ark-24.12.0.tar.xz";
+      sha256 = "04h75n0gmlmhlcgw5a6ci5y1an19kig72zf1rf3nkrf2bh5fbs59";
+      name = "ark-24.12.0.tar.xz";
     };
   };
   artikulate = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/artikulate-24.08.3.tar.xz";
-      sha256 = "1lldvm1xjqs987c5mlm5arwmrwqn19wms2816d8whp9gi4wvv70p";
-      name = "artikulate-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/artikulate-24.12.0.tar.xz";
+      sha256 = "06svf5jfn9gq0naycp9hrzs2d8b4pb9i5npcsrr94056kricq3nw";
+      name = "artikulate-24.12.0.tar.xz";
     };
   };
   audex = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/audex-24.08.3.tar.xz";
-      sha256 = "1635cbn5nkygsqkbr8dxxn32liiyqfpdw9mxjpgbj0lgvj1mlq6x";
-      name = "audex-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/audex-24.12.0.tar.xz";
+      sha256 = "1bzfcqasf6fymy6vkw0wafynlrkil7x47k5sbydynj97rxwa10l6";
+      name = "audex-24.12.0.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/audiocd-kio-24.08.3.tar.xz";
-      sha256 = "1kz7p27zyr3klpw0k5snhlgv923kxv3nhpz6w493w1fpk5g0wa1y";
-      name = "audiocd-kio-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/audiocd-kio-24.12.0.tar.xz";
+      sha256 = "1n699fha48ys2nlv1kiyyy05yh0gdnqd1rpdaqpi1ww1a34v1wik";
+      name = "audiocd-kio-24.12.0.tar.xz";
     };
   };
   audiotube = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/audiotube-24.08.3.tar.xz";
-      sha256 = "01s70lvp5bv3cr75j7ckrcw30c0xk8d112znrmcfkwyn28s25ryl";
-      name = "audiotube-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/audiotube-24.12.0.tar.xz";
+      sha256 = "01wm4b7hkkgzapvzajhjjp1nbw3l93h45xh9lmq98xnhplvr5fih";
+      name = "audiotube-24.12.0.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/baloo-widgets-24.08.3.tar.xz";
-      sha256 = "1ph9r5mvqx287x2ch32hlzv3sjqvnmqgnignm6lmrx28ian6x9bq";
-      name = "baloo-widgets-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/baloo-widgets-24.12.0.tar.xz";
+      sha256 = "05mnxvin5r65n0rqmlswh2il8zab9bk47iy5a7c84bccaa8352cq";
+      name = "baloo-widgets-24.12.0.tar.xz";
     };
   };
   blinken = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/blinken-24.08.3.tar.xz";
-      sha256 = "1dmfxyd10s3cgrfkii5gsp22i5kzrzvb0ba1l1vclrra8ja4m2q4";
-      name = "blinken-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/blinken-24.12.0.tar.xz";
+      sha256 = "1fnsccswb0nis0vzixpy9cxsv1iaywba14w792mj8av1gcf2bvn2";
+      name = "blinken-24.12.0.tar.xz";
     };
   };
   bomber = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/bomber-24.08.3.tar.xz";
-      sha256 = "1gs5hcjhdjb76mr92p3zpapxy14ilwbhrkxmi6x2mx7ql552khfs";
-      name = "bomber-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/bomber-24.12.0.tar.xz";
+      sha256 = "1yn4v8nmva7i72mcvlwlavh8r222m5w8jqxn8b4026nf3g12rcfh";
+      name = "bomber-24.12.0.tar.xz";
     };
   };
   bovo = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/bovo-24.08.3.tar.xz";
-      sha256 = "1rzcqr3anaxvrlh81gsha1xj0wkxd2inybgzf6kn0iadrllvw7p3";
-      name = "bovo-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/bovo-24.12.0.tar.xz";
+      sha256 = "0jz9mv70y51121ggicfbwxnv5zmgjvpxb22m0vqc75vlsywx6kgr";
+      name = "bovo-24.12.0.tar.xz";
     };
   };
   calendarsupport = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/calendarsupport-24.08.3.tar.xz";
-      sha256 = "1d5hh7x3dr18cq4q6liqzdr157gdps07yik8n1d1s4s058jn2mra";
-      name = "calendarsupport-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/calendarsupport-24.12.0.tar.xz";
+      sha256 = "07pjdhv0lbq0mnb9x75b67frp2l6wwkd3grjppc7w1j81mf10819";
+      name = "calendarsupport-24.12.0.tar.xz";
     };
   };
   calindori = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/calindori-24.08.3.tar.xz";
-      sha256 = "18bj95j6kdzgpbdpdscff3pjiyc0ki8lawkv9f6b8cr0b3b439vx";
-      name = "calindori-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/calindori-24.12.0.tar.xz";
+      sha256 = "1fy0hkjvni8svxspi7jxmy0dwsz9z940kssyrw9cgy2k0prh790v";
+      name = "calindori-24.12.0.tar.xz";
+    };
+  };
+  calligra = {
+    version = "24.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.12.0/src/calligra-24.12.0.tar.xz";
+      sha256 = "15v03yd9yf02y6iqp3h7k9nwp23srgvsqxikwj7gif11h4g9zf3i";
+      name = "calligra-24.12.0.tar.xz";
     };
   };
   cantor = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/cantor-24.08.3.tar.xz";
-      sha256 = "0k698l7x9y9327zs2zip71msxxqv3y5z9z71jib9q0h7c9dgc8an";
-      name = "cantor-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/cantor-24.12.0.tar.xz";
+      sha256 = "0dzkfg980ah0n1zrjjrrp9sa5km16gxkid1nb64xc33y6wrplciw";
+      name = "cantor-24.12.0.tar.xz";
     };
   };
   cervisia = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/cervisia-24.08.3.tar.xz";
-      sha256 = "0sdr279vqxp7bqlgs1jxb8gr9d69h3rj0q0cryv5rd86s440bxin";
-      name = "cervisia-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/cervisia-24.12.0.tar.xz";
+      sha256 = "02w24gfjzk5a4zzfhh5ai0c31ngj8fcnjb2jzi107zrlqkccg2d8";
+      name = "cervisia-24.12.0.tar.xz";
     };
   };
   colord-kde = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/colord-kde-24.08.3.tar.xz";
-      sha256 = "1lh2da3vws2bp4n54kfpwx60ml28fx506b28ibw7pry3zmf5x2df";
-      name = "colord-kde-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/colord-kde-24.12.0.tar.xz";
+      sha256 = "1r70wyr32r5lzm4f1ggw77r7i160fn1rgpv9ba3hr91g6wvn4g7h";
+      name = "colord-kde-24.12.0.tar.xz";
     };
   };
   dolphin = {
-    version = "24.08.3";
+    version = "24.12.0.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/dolphin-24.08.3.tar.xz";
-      sha256 = "0vc0hm96li0jvy1yh7sizmq5yqhzxkc5yjnaqry0ryqrc23wxfwm";
-      name = "dolphin-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/dolphin-24.12.0.1.tar.xz";
+      sha256 = "18wk8p7n0l36d9s9aryl4wvhcx1qcfmlzdqq9b2a0880g4na9mir";
+      name = "dolphin-24.12.0.1.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/dolphin-plugins-24.08.3.tar.xz";
-      sha256 = "0c6nwndm3mk1g3j4vcbxa4i67h9y9gzcblysy532zvvn5cqmjwm6";
-      name = "dolphin-plugins-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/dolphin-plugins-24.12.0.tar.xz";
+      sha256 = "0v915jjlbqaa8jyn61pizgz1lcxkczh8sg655x3g0gk016907zgd";
+      name = "dolphin-plugins-24.12.0.tar.xz";
     };
   };
   dragon = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/dragon-24.08.3.tar.xz";
-      sha256 = "0k3bnxn0v52m1fxv8m3c2vq8kb6bzkkjw2mrpf7kc6zi0jni1br4";
-      name = "dragon-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/dragon-24.12.0.tar.xz";
+      sha256 = "0283l22ki8d70hj2v56f89n8xqwp6gixw4dp1bpq7vj8d4gzg1qx";
+      name = "dragon-24.12.0.tar.xz";
     };
   };
   elisa = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/elisa-24.08.3.tar.xz";
-      sha256 = "1myvrhgdah85bsxqk4d89dgmjjm86427lhzm2f15dz05dvrynslv";
-      name = "elisa-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/elisa-24.12.0.tar.xz";
+      sha256 = "13gzfgg1kmh07aq85hwg4vj3xyzgi8d05gc4pyxa7kma862js83m";
+      name = "elisa-24.12.0.tar.xz";
     };
   };
   eventviews = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/eventviews-24.08.3.tar.xz";
-      sha256 = "00vy8alz6ssa9kxnamavcp34whnq9039fvxj0sdpwh4v27l84cns";
-      name = "eventviews-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/eventviews-24.12.0.tar.xz";
+      sha256 = "129h83jfqgry24vh4lr3ccx8bd0n23h4270fmhgl1fvchdrx9sdq";
+      name = "eventviews-24.12.0.tar.xz";
     };
   };
   falkon = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/falkon-24.08.3.tar.xz";
-      sha256 = "15wvih40jqbf7wrkrs233wx6apdhh3819xpdyqzmkyjr7kd0yi65";
-      name = "falkon-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/falkon-24.12.0.tar.xz";
+      sha256 = "0xyqx9f33ka5xwxxgqjyn42zmqvaxq2d36ncim0gz9pv3ww6na1b";
+      name = "falkon-24.12.0.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ffmpegthumbs-24.08.3.tar.xz";
-      sha256 = "1i6aqfly95jjcszvw6sqvng15sk4bdxhs3qknwl8hwz6d063ci8r";
-      name = "ffmpegthumbs-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ffmpegthumbs-24.12.0.tar.xz";
+      sha256 = "1l6li6022j09b8gdv23lwhmw59522irkm4900c70lfilyzyvxiqm";
+      name = "ffmpegthumbs-24.12.0.tar.xz";
     };
   };
   filelight = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/filelight-24.08.3.tar.xz";
-      sha256 = "0dygpx5j7p30d69kfpkhhn0kbb1ac68c7q936nv78r5iy6qac3li";
-      name = "filelight-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/filelight-24.12.0.tar.xz";
+      sha256 = "1c5nsgkdngsh2fda65phqscg8w1mqv5r6sch2xpkpp7pfh6jy47q";
+      name = "filelight-24.12.0.tar.xz";
     };
   };
   francis = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/francis-24.08.3.tar.xz";
-      sha256 = "06dsb3hxwa9f2mjvw474s47abpj60nksaj9fc4cycp42h1j46rj3";
-      name = "francis-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/francis-24.12.0.tar.xz";
+      sha256 = "1wx32q0p0kk2n7bincr9s8w1asbwzqdwj4rj7jac887d89xfjsmi";
+      name = "francis-24.12.0.tar.xz";
     };
   };
   ghostwriter = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ghostwriter-24.08.3.tar.xz";
-      sha256 = "18spalv7svjgz76s2rvqnlkh5x26q57bnkvaap9q4pjjl0nzvr75";
-      name = "ghostwriter-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ghostwriter-24.12.0.tar.xz";
+      sha256 = "03ilg9dgsgp98dq5a1nswkgacnr4p436m0g6yvqn46rlmd1mdxk0";
+      name = "ghostwriter-24.12.0.tar.xz";
     };
   };
   granatier = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/granatier-24.08.3.tar.xz";
-      sha256 = "1hr46ayg45wxz7m0r2al7yysapw6jkifqic09159n803n5rrqnjl";
-      name = "granatier-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/granatier-24.12.0.tar.xz";
+      sha256 = "1xjshwjd2j5nnzjmlwgfm9wjiacylxhd5msp4971iy6g287n7a86";
+      name = "granatier-24.12.0.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/grantlee-editor-24.08.3.tar.xz";
-      sha256 = "099wc05idak40dgzv5lkb4y8ywcngxc4qg8y8nrdg58z3hqv0n1r";
-      name = "grantlee-editor-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/grantlee-editor-24.12.0.tar.xz";
+      sha256 = "1iqbkf90gw00icc4gg1572l3j1w6fnf3bia4frdkj426sbppydb5";
+      name = "grantlee-editor-24.12.0.tar.xz";
     };
   };
   grantleetheme = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/grantleetheme-24.08.3.tar.xz";
-      sha256 = "1sl6bc22xgakpw4p6zfxifjsy5qgw8plbd8m0s456ch8f66np4lp";
-      name = "grantleetheme-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/grantleetheme-24.12.0.tar.xz";
+      sha256 = "1yq7rsgmli0f0sf2y6yiszg49c9wfj8ij516f3b8iy42jzhndr91";
+      name = "grantleetheme-24.12.0.tar.xz";
     };
   };
   gwenview = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/gwenview-24.08.3.tar.xz";
-      sha256 = "0ikpmf3w441y7jikkx92dmgc0v1pjwl0pj9gjfznkhns59bix9cr";
-      name = "gwenview-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/gwenview-24.12.0.tar.xz";
+      sha256 = "1p2aaqw778xak2wjzb9gwf24gv1gb674ykdqwm9655idjl1i15vl";
+      name = "gwenview-24.12.0.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/incidenceeditor-24.08.3.tar.xz";
-      sha256 = "10nb3mz76l693512lnygm9hf4a8iwxcdpkh51d57wsk18cs0dhn2";
-      name = "incidenceeditor-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/incidenceeditor-24.12.0.tar.xz";
+      sha256 = "07gg1zwypdmmqjh50x23nmhlwkh4ws8pwghkxkx26zs0z3g0paiq";
+      name = "incidenceeditor-24.12.0.tar.xz";
     };
   };
   isoimagewriter = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/isoimagewriter-24.08.3.tar.xz";
-      sha256 = "0hh2d18a05d8vf1gmdwcfq3az11fs0ifq29vslsr0j11vqijx9li";
-      name = "isoimagewriter-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/isoimagewriter-24.12.0.tar.xz";
+      sha256 = "0r2clskzl5jv5q3d8qck5rixcs615iq4g9nfz3l1svk6cglqf5lb";
+      name = "isoimagewriter-24.12.0.tar.xz";
     };
   };
   itinerary = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/itinerary-24.08.3.tar.xz";
-      sha256 = "0py72d4hs72751ra11vmnb8iih1sq5lmcaahbw8drlzfhz432vr2";
-      name = "itinerary-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/itinerary-24.12.0.tar.xz";
+      sha256 = "131f0mz8jzwbj74ajy30avf5wnz48yd7hybaq7b360wa6ni3dfvn";
+      name = "itinerary-24.12.0.tar.xz";
     };
   };
   juk = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/juk-24.08.3.tar.xz";
-      sha256 = "1aicx1n6qq2h2ms27spb8yzfyd12nwi6z6yxfmqz4130f81b8nil";
-      name = "juk-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/juk-24.12.0.tar.xz";
+      sha256 = "1ayfnlfzy3vdxg0w9qwbxrmmv8rkav773b7dn9j4sb2p6ydcpd8j";
+      name = "juk-24.12.0.tar.xz";
     };
   };
   k3b = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/k3b-24.08.3.tar.xz";
-      sha256 = "17y1layazwcy2lbj6cs5w7ds473xwxwzmmavq8gwlf11zd5c75xw";
-      name = "k3b-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/k3b-24.12.0.tar.xz";
+      sha256 = "0caa7f3lidjavdngdva7gl09mhkz1s5dmpw1lyk8sxasck9aw99g";
+      name = "k3b-24.12.0.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kaccounts-integration-24.08.3.tar.xz";
-      sha256 = "1ip35wj8gknhmz3g5xfhca2wgylgq20gifw6iid43hvp8rrckbvn";
-      name = "kaccounts-integration-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kaccounts-integration-24.12.0.tar.xz";
+      sha256 = "0cxlsgw3amrnhh8ip9a31yq2m4r1gi6vrjpdjxs04fa5vl5s1s04";
+      name = "kaccounts-integration-24.12.0.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kaccounts-providers-24.08.3.tar.xz";
-      sha256 = "1r0h48g9c24vsdziblnwjq37bcy8xiq5vf8bm63dg0308yn22qdg";
-      name = "kaccounts-providers-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kaccounts-providers-24.12.0.tar.xz";
+      sha256 = "02krprkw4zp19drf142ljkzj6yndm54xh7xjmvsqmh9l9k9898hy";
+      name = "kaccounts-providers-24.12.0.tar.xz";
     };
   };
   kaddressbook = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kaddressbook-24.08.3.tar.xz";
-      sha256 = "1mz42cp96h7qsmrgxjmqigl70qwbfwf73sk5i4as2zrfp2x92jm9";
-      name = "kaddressbook-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kaddressbook-24.12.0.tar.xz";
+      sha256 = "0p4s1xv21mjlyd24m8sk5adqav40wk78pfrns8vprr4klmspbpj4";
+      name = "kaddressbook-24.12.0.tar.xz";
     };
   };
   kajongg = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kajongg-24.08.3.tar.xz";
-      sha256 = "1q9jqdaanknjxax2a2as4c8lydd7nkw2i81ac5bbq6sakr262p0v";
-      name = "kajongg-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kajongg-24.12.0.tar.xz";
+      sha256 = "08vpf9gm9knlr3isf1xnvb92wyrmha9my25z150r6xcncnacj5p8";
+      name = "kajongg-24.12.0.tar.xz";
     };
   };
   kalarm = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kalarm-24.08.3.tar.xz";
-      sha256 = "0qqgbixmbf24nczzwg92a080adqz6pfk5qsvk0hsxb5sfhr9a4p2";
-      name = "kalarm-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kalarm-24.12.0.tar.xz";
+      sha256 = "0wpg6lvmi286v8r8amgpc0qaaib3waww3dik77n9mcmhc723d539";
+      name = "kalarm-24.12.0.tar.xz";
     };
   };
   kalgebra = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kalgebra-24.08.3.tar.xz";
-      sha256 = "1mam07bnz1nnjjzc2pw0l9w1ahqcri4mrj2cn17634284g1mh3s4";
-      name = "kalgebra-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kalgebra-24.12.0.tar.xz";
+      sha256 = "0jnn5nqggi974shmr34iaffjvdfn32hp9i0xadbys9p1incfsz56";
+      name = "kalgebra-24.12.0.tar.xz";
     };
   };
   kalk = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kalk-24.08.3.tar.xz";
-      sha256 = "061dkn3r21f3400iq60ka9snxspj10pkhyf314670iknb7zaia1p";
-      name = "kalk-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kalk-24.12.0.tar.xz";
+      sha256 = "157awnc1g56vnc3mishvpl06kr2avcrpjvq75pwi0kjzw1h7kkcq";
+      name = "kalk-24.12.0.tar.xz";
     };
   };
   kalm = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kalm-24.08.3.tar.xz";
-      sha256 = "058mb6vr637camw280x62jshfb58la7llvkrnzj947z1jgr3zi71";
-      name = "kalm-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kalm-24.12.0.tar.xz";
+      sha256 = "0b5b98vlgfg2gfd3nhq21k2kk67b05kmfi6hr0f33cck03dgwnc3";
+      name = "kalm-24.12.0.tar.xz";
     };
   };
   kalzium = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kalzium-24.08.3.tar.xz";
-      sha256 = "10y45avsr91snya0sazk6kjkf9x47siw8vfp1rik39yxqva5h2r8";
-      name = "kalzium-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kalzium-24.12.0.tar.xz";
+      sha256 = "1jcv3ydhf9rafxwnlv70bdshm6534fgr4x17drn7rriidi1gdpwr";
+      name = "kalzium-24.12.0.tar.xz";
     };
   };
   kamera = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kamera-24.08.3.tar.xz";
-      sha256 = "0742k19dr7nq3fc4mgbvwcd2qd2z3q7rx9pqmyqlw9wzi1rr56dp";
-      name = "kamera-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kamera-24.12.0.tar.xz";
+      sha256 = "0c0xyvc6f37f2dzfh4qqjgs8ql76sw424vamklqjgw5avln3sy2p";
+      name = "kamera-24.12.0.tar.xz";
     };
   };
   kamoso = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kamoso-24.08.3.tar.xz";
-      sha256 = "1c3bk706m6n0ync3i9jm0aknk9nl17hdk9p57m2z73cfkq731w7p";
-      name = "kamoso-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kamoso-24.12.0.tar.xz";
+      sha256 = "08qahadv4lf9ybimr1a6hxjqrwkqxv9vsmfnhq59c4x7gmlns3qr";
+      name = "kamoso-24.12.0.tar.xz";
     };
   };
   kanagram = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kanagram-24.08.3.tar.xz";
-      sha256 = "1yxlv21187iq0jw4w9582lsbgdx1ij7g45121xm8724vwxmhrrlp";
-      name = "kanagram-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kanagram-24.12.0.tar.xz";
+      sha256 = "1fp7rssn6skldahkz4lzdk5sh5b9jj5a9k0z92h5ikzslywkr91x";
+      name = "kanagram-24.12.0.tar.xz";
     };
   };
   kapman = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kapman-24.08.3.tar.xz";
-      sha256 = "13zr8vjjhpf5ng4qz6jhbbzmd05vcanwq4wp39iwfa2hls1a65vf";
-      name = "kapman-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kapman-24.12.0.tar.xz";
+      sha256 = "1h1ir4hnmfgrifbrw4h2cp78mb4pnynbd8r72mrl5jsd1wkjlc58";
+      name = "kapman-24.12.0.tar.xz";
     };
   };
   kapptemplate = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kapptemplate-24.08.3.tar.xz";
-      sha256 = "124gnzdydpwnm8vrnlyjrqqv9v6mmrrx6cw4x9sj8cp5ky7mypj0";
-      name = "kapptemplate-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kapptemplate-24.12.0.tar.xz";
+      sha256 = "1jqm2wci42rnv07gbh7bnxnbwz662knymbyknf7j2mw63lhkz769";
+      name = "kapptemplate-24.12.0.tar.xz";
     };
   };
   kasts = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kasts-24.08.3.tar.xz";
-      sha256 = "0xpwmjkffri24mgsvccksv5diqlr799z0h7ljqjnx0vjg3rs2lqq";
-      name = "kasts-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kasts-24.12.0.tar.xz";
+      sha256 = "19hifpnqcvxml6ximnk67pmqms1f2d8mvv49bxwnd0f62zl8wrj8";
+      name = "kasts-24.12.0.tar.xz";
     };
   };
   kate = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kate-24.08.3.tar.xz";
-      sha256 = "1wnla0n44hlh9dqi2r4y56zn0mn0l8039nf2wh5dw7zwbr1mddnc";
-      name = "kate-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kate-24.12.0.tar.xz";
+      sha256 = "0j13xm6ar36d75p8jvz1a18fk5g705smcznq6k6a5766hl6nm4m5";
+      name = "kate-24.12.0.tar.xz";
     };
   };
   katomic = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/katomic-24.08.3.tar.xz";
-      sha256 = "0l8hw3srdc1hnlcxi7nml1rrwf875lh4nq75qkc5fivy45j6n9cy";
-      name = "katomic-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/katomic-24.12.0.tar.xz";
+      sha256 = "10bp9dmn87i7bfs8yjmb0rh7mdpq15jmzgm48anwln68sn5iby1q";
+      name = "katomic-24.12.0.tar.xz";
     };
   };
   kbackup = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kbackup-24.08.3.tar.xz";
-      sha256 = "139gwd932s8xx6b686v2m5fnrpjbnaxbfy795mdd1wpzp3zgkw4z";
-      name = "kbackup-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kbackup-24.12.0.tar.xz";
+      sha256 = "0ajvhb3lvp8qaa3b9zds7vh38vqmfhxlvfdik961dhpjflzcbl92";
+      name = "kbackup-24.12.0.tar.xz";
     };
   };
   kblackbox = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kblackbox-24.08.3.tar.xz";
-      sha256 = "0nanpj145w1y24x0wdgy6r1jwprdn01676icgy768aidbqwrwl61";
-      name = "kblackbox-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kblackbox-24.12.0.tar.xz";
+      sha256 = "187qc4159dz67a9mrp6q5vgqx4aggjhwgb8qsyx51lcaw3m49fn8";
+      name = "kblackbox-24.12.0.tar.xz";
     };
   };
   kblocks = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kblocks-24.08.3.tar.xz";
-      sha256 = "0746drc1nydzsjzn0x102k0ca317p5ym7qgy1a0ljmnxvlzli4lx";
-      name = "kblocks-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kblocks-24.12.0.tar.xz";
+      sha256 = "1831si4rvz26jbwgy889cgjls85q29dp3nps2wy55scw95v1hv96";
+      name = "kblocks-24.12.0.tar.xz";
     };
   };
   kbounce = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kbounce-24.08.3.tar.xz";
-      sha256 = "1nraknma6fpn9122zq9knawvpdrsnx8pbkpw3agzd0w12i5cc9fa";
-      name = "kbounce-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kbounce-24.12.0.tar.xz";
+      sha256 = "0lq8cr11nzarr4fi19s77xlzmdnwaba0f6p5i9inqid9snz86jfj";
+      name = "kbounce-24.12.0.tar.xz";
     };
   };
   kbreakout = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kbreakout-24.08.3.tar.xz";
-      sha256 = "1l2z060qx4i6j4ndy2rf10rwvql6v71085da18ncw22y25nrwmfj";
-      name = "kbreakout-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kbreakout-24.12.0.tar.xz";
+      sha256 = "01wddc69fayn8xv2b2w9w731q990mgyl1pl3h9k4w6bsypm7dx09";
+      name = "kbreakout-24.12.0.tar.xz";
     };
   };
   kbruch = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kbruch-24.08.3.tar.xz";
-      sha256 = "122d5yh4gh9ligfvd7qryb94hwdxgpnqprhm8y81jy58a5c00j9p";
-      name = "kbruch-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kbruch-24.12.0.tar.xz";
+      sha256 = "1glc3hp6mxmd1s85ip5nmdivm7lm6vl01qyns8qfjm44nk4shqz0";
+      name = "kbruch-24.12.0.tar.xz";
     };
   };
   kcachegrind = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kcachegrind-24.08.3.tar.xz";
-      sha256 = "06rfpzxh6kk2b4ks8bkmlm5hf70qc2sy6wkr9my1fnw58h7aclbg";
-      name = "kcachegrind-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kcachegrind-24.12.0.tar.xz";
+      sha256 = "1fj87j52xnf0ya1g3b6m2c2zvyr57f5wpd6qp86fjx48y7i26ghn";
+      name = "kcachegrind-24.12.0.tar.xz";
     };
   };
   kcalc = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kcalc-24.08.3.tar.xz";
-      sha256 = "0804id3vg3h9bism9g7s2f70qh82gpm81qb91wvygwijvfcrkhvy";
-      name = "kcalc-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kcalc-24.12.0.tar.xz";
+      sha256 = "0c1vr0lsgy3qwfrpkhmgpzkig11bhpc8pxjq8d1s1frx6rjdlyj6";
+      name = "kcalc-24.12.0.tar.xz";
     };
   };
   kcalutils = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kcalutils-24.08.3.tar.xz";
-      sha256 = "086qcg7d5cp2w8n27kmz1isd0k495ji3v6sxxjcw7l9164pcx1vn";
-      name = "kcalutils-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kcalutils-24.12.0.tar.xz";
+      sha256 = "1mbipfsf1j27a00zy4b0lm5smad4p7yqc6l389rfwdp9sph8vvww";
+      name = "kcalutils-24.12.0.tar.xz";
     };
   };
   kcharselect = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kcharselect-24.08.3.tar.xz";
-      sha256 = "16szpdzph283am18nhbw2s575vw5pw6ssvlf30l9xkw3rqykfni7";
-      name = "kcharselect-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kcharselect-24.12.0.tar.xz";
+      sha256 = "0gyyhkqrlahgjh4f3lycjb6z5r6wbjva56vfkyw11y0g1w04d9yh";
+      name = "kcharselect-24.12.0.tar.xz";
     };
   };
   kclock = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kclock-24.08.3.tar.xz";
-      sha256 = "17rciv73z5gdw3cvlk95rmqi39n9zpawq1dkf6hx480vhs352rv4";
-      name = "kclock-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kclock-24.12.0.tar.xz";
+      sha256 = "1795mjx96lc16d5y76qhl8l8csms7scfhiyr5wn47y4vf7i8s6vx";
+      name = "kclock-24.12.0.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kcolorchooser-24.08.3.tar.xz";
-      sha256 = "0cj12vzlk6y3chjhpfkykd8j3s0h48710iq7g5p4l0cj3byvyqwp";
-      name = "kcolorchooser-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kcolorchooser-24.12.0.tar.xz";
+      sha256 = "0kk7nh241v701f6aisy8dnhv4qhnvbp4j5i5h55nmix4y3fm5rdg";
+      name = "kcolorchooser-24.12.0.tar.xz";
     };
   };
   kcron = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kcron-24.08.3.tar.xz";
-      sha256 = "1ns5f5b1sf8x87l2hq52ny3z6c2s7zhjj5xc37aldxybbspkmx2w";
-      name = "kcron-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kcron-24.12.0.tar.xz";
+      sha256 = "0by99nhb6rz09mqb7qr9pdsldm4h3rjp31h77yghdjmafrixv7qn";
+      name = "kcron-24.12.0.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdebugsettings-24.08.3.tar.xz";
-      sha256 = "1j4150fb21qjyigp3cc9qhy5nzlzapi15d89ifdxndhf6l3crxsf";
-      name = "kdebugsettings-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdebugsettings-24.12.0.tar.xz";
+      sha256 = "1ydajyd0h28nx5bh2smqbk9m7q4j7nkpp5l4n4p8i4lf2hlg9bis";
+      name = "kdebugsettings-24.12.0.tar.xz";
     };
   };
   kdeconnect-kde = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdeconnect-kde-24.08.3.tar.xz";
-      sha256 = "0s7z9x1i32lclsbby0dwq9zahh00z4dfq1vdicfjj0mapn4mxq0h";
-      name = "kdeconnect-kde-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdeconnect-kde-24.12.0.tar.xz";
+      sha256 = "1m3l0yhl5yf3rpxpz0nj4w0j2jcf3y6gw84hiqwzblx53x9hrx1k";
+      name = "kdeconnect-kde-24.12.0.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kde-dev-scripts-24.08.3.tar.xz";
-      sha256 = "1n77pkl2wl7mcdncy9z9vx1wbyi6hpvixpy70msk0587kx7gnzsl";
-      name = "kde-dev-scripts-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kde-dev-scripts-24.12.0.tar.xz";
+      sha256 = "0vfni68y5q6fzs17rpafz1vsmzjv4zm26a8fyirxkiyybj8vz2jd";
+      name = "kde-dev-scripts-24.12.0.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kde-dev-utils-24.08.3.tar.xz";
-      sha256 = "1r1k6ihgv959wnprwycbvyy7kxas32lji6qjiiycnsp5fzkvnswx";
-      name = "kde-dev-utils-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kde-dev-utils-24.12.0.tar.xz";
+      sha256 = "0402cix6lcqja87i6kv58rb0cb5hzrvvp6nbcg1gicj3532himjz";
+      name = "kde-dev-utils-24.12.0.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdeedu-data-24.08.3.tar.xz";
-      sha256 = "13x2z8pnz3vh1y47s61r7kgjpidijwnwvbpsgkx3y387wys7xq8w";
-      name = "kdeedu-data-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdeedu-data-24.12.0.tar.xz";
+      sha256 = "0ccq4iyydb5cnfnk2vnswg8z6yrx64z7rifiqjs483sxman4vza2";
+      name = "kdeedu-data-24.12.0.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdegraphics-mobipocket-24.08.3.tar.xz";
-      sha256 = "0jm3gw2ssvqa3x9hdzl7wchid90x4n9dm62vf4z3nxfrlsd9akpf";
-      name = "kdegraphics-mobipocket-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdegraphics-mobipocket-24.12.0.tar.xz";
+      sha256 = "1ww928c76q82b8qw0dsg2fa92rg2l6hb716m01zyyfk0gmzmfzkp";
+      name = "kdegraphics-mobipocket-24.12.0.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdegraphics-thumbnailers-24.08.3.tar.xz";
-      sha256 = "0n1vqxwpb871b1w26bxcd39rb9mvcyqi8mgbrmvylb5sj6pl79xm";
-      name = "kdegraphics-thumbnailers-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdegraphics-thumbnailers-24.12.0.tar.xz";
+      sha256 = "1jxih221l5dbi3w4dys9aamasyhgsm7mxcg7gny7826v2x32mpfl";
+      name = "kdegraphics-thumbnailers-24.12.0.tar.xz";
     };
   };
   kde-inotify-survey = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kde-inotify-survey-24.08.3.tar.xz";
-      sha256 = "0fmma3vp01bckcg8pj51y310xinr3rdjb09i769xbrzqn3hmdndp";
-      name = "kde-inotify-survey-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kde-inotify-survey-24.12.0.tar.xz";
+      sha256 = "165fv3jkiqimcbn8p6v3iybdnfs5jsxr91wdb13xam5wvrd2bnk3";
+      name = "kde-inotify-survey-24.12.0.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdenetwork-filesharing-24.08.3.tar.xz";
-      sha256 = "0kjx9kf4779gpaw7j5lz0wy5j1l6bcr140kf121c6ihbnvnjnsaf";
-      name = "kdenetwork-filesharing-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdenetwork-filesharing-24.12.0.tar.xz";
+      sha256 = "01i96ylbyg0c63vpakvfc2aizysxb1brd9ciifzi304qbsqiz7j2";
+      name = "kdenetwork-filesharing-24.12.0.tar.xz";
     };
   };
   kdenlive = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdenlive-24.08.3.tar.xz";
-      sha256 = "17dk7c51kn9wppx9kl32db3zgfgpaj4w1cvbh7z5f5mx7g2n06xn";
-      name = "kdenlive-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdenlive-24.12.0.tar.xz";
+      sha256 = "12i8qbhlva53mg7jm5qz9mk6z93v1fczzb77z79aj9cwrr6h67f6";
+      name = "kdenlive-24.12.0.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdepim-addons-24.08.3.tar.xz";
-      sha256 = "0jd5n6jzrd3fkjkahcr0pxkcyzhcj8lbb4bk4v1ncdv77hy07chd";
-      name = "kdepim-addons-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdepim-addons-24.12.0.tar.xz";
+      sha256 = "1s47aq2izwcagr9ld75gw54snh1pbshim59h0pmzk5c633qwiw38";
+      name = "kdepim-addons-24.12.0.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdepim-runtime-24.08.3.tar.xz";
-      sha256 = "0vyyzj345fpvgjrr52wip605m01fhk16m82xp9iczdl7bxbrnhbc";
-      name = "kdepim-runtime-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdepim-runtime-24.12.0.tar.xz";
+      sha256 = "18jq5a0aq5m9nclfz4gq8hc6dv386ca4hdzzir4bxc2snw4l7xl0";
+      name = "kdepim-runtime-24.12.0.tar.xz";
     };
   };
   kdesdk-kio = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdesdk-kio-24.08.3.tar.xz";
-      sha256 = "1xsjv5aazamk2dlbbbmvzx79ipdn10sk2h0pwk1vi4lmsxbh1csg";
-      name = "kdesdk-kio-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdesdk-kio-24.12.0.tar.xz";
+      sha256 = "1s2rrm73mijc3bjp8dq9l8avv3jmya0vp3jx6mjcm48xmbxd9399";
+      name = "kdesdk-kio-24.12.0.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdesdk-thumbnailers-24.08.3.tar.xz";
-      sha256 = "1wrd39nzkc8gp4xf6p3ymlrlm9c7aqh5ic2rd61i8097zk3l9sxp";
-      name = "kdesdk-thumbnailers-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdesdk-thumbnailers-24.12.0.tar.xz";
+      sha256 = "0g6l2m7p2x3rx9ar65hr7fhdmh321c2lzd0g2q5gv4c82z36p0d9";
+      name = "kdesdk-thumbnailers-24.12.0.tar.xz";
     };
   };
   kdevelop = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdevelop-24.08.3.tar.xz";
-      sha256 = "0wfgyhd70iclkki5cmpa9jji2vab44m4572d1r8n9070fab0qsd1";
-      name = "kdevelop-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdevelop-24.12.0.tar.xz";
+      sha256 = "0c92p2c34rinli9y8rf0hj5jvr2maz121w7b9ysrbjb04dbzv9vj";
+      name = "kdevelop-24.12.0.tar.xz";
     };
   };
   kdev-php = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdev-php-24.08.3.tar.xz";
-      sha256 = "1dp8ar0dnq3jld2d2bih2igp65nprq6mdv12a9xl63wlhpy1s9wj";
-      name = "kdev-php-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdev-php-24.12.0.tar.xz";
+      sha256 = "0r7wsb2c78xxi5nk70xmycxyp4rgjll0lgj9a3gz23dnalvg30ad";
+      name = "kdev-php-24.12.0.tar.xz";
     };
   };
   kdev-python = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdev-python-24.08.3.tar.xz";
-      sha256 = "1hnw1p71l8aq731fpxczvxgcn510lh2kz00zak5m3z8b0cq4qr05";
-      name = "kdev-python-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdev-python-24.12.0.tar.xz";
+      sha256 = "1qdvki0161f42slj7sjz6bv7r34p5w4s4synl4k21xklsnyl1ss9";
+      name = "kdev-python-24.12.0.tar.xz";
     };
   };
   kdf = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdf-24.08.3.tar.xz";
-      sha256 = "1jlfhq2rgrzrrhp2az3g0hlq8bc2l5ca5fhw1rly548aw26xksxm";
-      name = "kdf-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdf-24.12.0.tar.xz";
+      sha256 = "1fnglrzjpag6px37p80mf3b13bz3xpq2as5v1sk1ka3nhvbj279g";
+      name = "kdf-24.12.0.tar.xz";
     };
   };
   kdialog = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdialog-24.08.3.tar.xz";
-      sha256 = "1hvgg52wp8dpl950j60dimmnn5agqpm3y39ck9nz0qv58ndjw6kq";
-      name = "kdialog-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdialog-24.12.0.tar.xz";
+      sha256 = "17sn9sc7hwdqqf80bag865msl88hywgia8izzfrsq54v054sl8k9";
+      name = "kdialog-24.12.0.tar.xz";
     };
   };
   kdiamond = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kdiamond-24.08.3.tar.xz";
-      sha256 = "1bv8nsk99skajls8drc7dnlhpr5ygsdqj2wign3yrp3vl56i65j5";
-      name = "kdiamond-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kdiamond-24.12.0.tar.xz";
+      sha256 = "03cn11cg73n0x6vf7w2jvbvip362pvkvbvhm4969khk2h708mk0x";
+      name = "kdiamond-24.12.0.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/keditbookmarks-24.08.3.tar.xz";
-      sha256 = "18f25b48wkjygba91yzsd0jh8lrfs7z3cgvj49nbyyl7z526ad06";
-      name = "keditbookmarks-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/keditbookmarks-24.12.0.tar.xz";
+      sha256 = "1g95bglhh0zr6y73fwqi3b8gpka253vsjg5nihwgqi74mdv3sn1c";
+      name = "keditbookmarks-24.12.0.tar.xz";
     };
   };
   keysmith = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/keysmith-24.08.3.tar.xz";
-      sha256 = "1fd7dn8gsy0mcdrb24783iavizvp836dr2xqpzj6fidkvlfjfyv9";
-      name = "keysmith-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/keysmith-24.12.0.tar.xz";
+      sha256 = "09d390jzvc5mqx78p66bkbqn7kwdlzwyvxgkzvcnsg3q846qqyz5";
+      name = "keysmith-24.12.0.tar.xz";
     };
   };
   kfind = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kfind-24.08.3.tar.xz";
-      sha256 = "0hvr17fzglsvyflvdxs82nl5h8x4frjs5hkmrl07gmb8b4vf8vlj";
-      name = "kfind-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kfind-24.12.0.tar.xz";
+      sha256 = "0f8s88pchch0yilqn82kbnnsqgi0gjfjplpki7xqpzvdcvdd9af1";
+      name = "kfind-24.12.0.tar.xz";
     };
   };
   kfourinline = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kfourinline-24.08.3.tar.xz";
-      sha256 = "0d37nh88xpq3x17v668j1irfdv56nml8jvyc4nb6b8mh86caajjr";
-      name = "kfourinline-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kfourinline-24.12.0.tar.xz";
+      sha256 = "0phi97jycqrclzmf5hp0sffvhacxbnmmwbrnwbpanc7lx1jxjbhy";
+      name = "kfourinline-24.12.0.tar.xz";
     };
   };
   kgeography = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kgeography-24.08.3.tar.xz";
-      sha256 = "0dn6a5jyh6l7fiv1g1kf096ih9yj9j5vg6zcdrl0k6d3qnqs58fd";
-      name = "kgeography-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kgeography-24.12.0.tar.xz";
+      sha256 = "0xg02dpvv2d0d44rpkg5m6jz1xf9ahlfhhz9rpgrihk2sk098nwn";
+      name = "kgeography-24.12.0.tar.xz";
     };
   };
   kget = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kget-24.08.3.tar.xz";
-      sha256 = "106qfxk6irzibd5mvvb92m71395b8zkm4l34c5yblfgdfs6l507c";
-      name = "kget-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kget-24.12.0.tar.xz";
+      sha256 = "1wjlmsdkx1gqrijw5ak69ql6yxznzw5kadgcqv64g3pjqhz0zgam";
+      name = "kget-24.12.0.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kgoldrunner-24.08.3.tar.xz";
-      sha256 = "0vz8w2pd1hzry4526ggahyy12ah4gggalkcvynhnmwknd0qlir0c";
-      name = "kgoldrunner-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kgoldrunner-24.12.0.tar.xz";
+      sha256 = "03h5ifs64r4s5vqylzab7r3ay36yr3wjq0gsb16hq4ra83k3wv8f";
+      name = "kgoldrunner-24.12.0.tar.xz";
     };
   };
   kgpg = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kgpg-24.08.3.tar.xz";
-      sha256 = "1sk8i85viaqjiqhyd52cy45w29yygfhsr60rr4sq8lf32j44pcch";
-      name = "kgpg-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kgpg-24.12.0.tar.xz";
+      sha256 = "1hpby1512z7g03das2rh6i0qr2z9c5qm06wysavq0p2hnr55q054";
+      name = "kgpg-24.12.0.tar.xz";
     };
   };
   kgraphviewer = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kgraphviewer-24.08.3.tar.xz";
-      sha256 = "0ivnq9iyw015im8lnyqh711183gzj1id64f8123xv2m13mxiif12";
-      name = "kgraphviewer-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kgraphviewer-24.12.0.tar.xz";
+      sha256 = "0icnwyfr0cbbasraf2pqvfajc3rr8a15kar6j93nn6h031w2vq0c";
+      name = "kgraphviewer-24.12.0.tar.xz";
     };
   };
   khangman = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/khangman-24.08.3.tar.xz";
-      sha256 = "117wxsaysxd9fdjh93criw4h26c7azgsnnvx76jb0l178w7c1vdd";
-      name = "khangman-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/khangman-24.12.0.tar.xz";
+      sha256 = "0wv01lwbnzjlqmq6hv70qlawm76bl502p7wc0xhxhjmx3wrfj240";
+      name = "khangman-24.12.0.tar.xz";
     };
   };
   khealthcertificate = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/khealthcertificate-24.08.3.tar.xz";
-      sha256 = "1rr3cb6vw50zfjjl5h1qq7gh87960c74771drz2a5g8r1qsdzrrn";
-      name = "khealthcertificate-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/khealthcertificate-24.12.0.tar.xz";
+      sha256 = "1j5y1agxl54rp3x4azfi7hmb6jxf89bcfm1hfsi5x0r61pb5hndg";
+      name = "khealthcertificate-24.12.0.tar.xz";
     };
   };
   khelpcenter = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/khelpcenter-24.08.3.tar.xz";
-      sha256 = "1hl6pvnw4dp6fl4ri3a8hhyww0j1bk5wk0nn61acs1qmaa4pbfv0";
-      name = "khelpcenter-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/khelpcenter-24.12.0.tar.xz";
+      sha256 = "0f8vwckmqk00xiqwmazzagwa4fy5ii80zw7gn5r7fqkp7kb5761g";
+      name = "khelpcenter-24.12.0.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kidentitymanagement-24.08.3.tar.xz";
-      sha256 = "0kc3bx4ans4bvcg0ksdg510sw57zycj6qjkh95kh8x7bj1d5mrwf";
-      name = "kidentitymanagement-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kidentitymanagement-24.12.0.tar.xz";
+      sha256 = "05wj5ccili8ajf6m22drfmrr7ys1ib4y8xphkalwic7irpaavlvv";
+      name = "kidentitymanagement-24.12.0.tar.xz";
     };
   };
   kig = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kig-24.08.3.tar.xz";
-      sha256 = "0f6glgg4n0jlawn6qc3ly8c91l549a7hia8j0wg2y2xafs8d1vn8";
-      name = "kig-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kig-24.12.0.tar.xz";
+      sha256 = "15xkprx1kjnw7pybaiis3f0x5j8zdyh6znr083ls1hn096529v4r";
+      name = "kig-24.12.0.tar.xz";
     };
   };
   kigo = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kigo-24.08.3.tar.xz";
-      sha256 = "16a7yl8l5n4kl3jn5b5yl7dyd7fpqngyyb3j3ij4v9wxvqyy0iiz";
-      name = "kigo-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kigo-24.12.0.tar.xz";
+      sha256 = "0vggf45nk5r4ri0asmls5l3gh03b47iq6yb3v0d6w61jyczyk2n9";
+      name = "kigo-24.12.0.tar.xz";
     };
   };
   killbots = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/killbots-24.08.3.tar.xz";
-      sha256 = "0c0bkg03mi4hzlc9cvxr7g736irgyihbxvvm0ks4sw21panmcn9s";
-      name = "killbots-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/killbots-24.12.0.tar.xz";
+      sha256 = "0z6vay7s67s6vr9i8zsa346na78cgvynyicqyp76gw0khv31rvc7";
+      name = "killbots-24.12.0.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kimagemapeditor-24.08.3.tar.xz";
-      sha256 = "1i0pgqrhs8s6vz0r2v5sjgaqy3k6wz97wp48hjs9pr4cz2v5i2pj";
-      name = "kimagemapeditor-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kimagemapeditor-24.12.0.tar.xz";
+      sha256 = "1jmsfkyhbday27hg4rlfzy2lcrn6zqn75bi5is03ilj1y4kvw737";
+      name = "kimagemapeditor-24.12.0.tar.xz";
     };
   };
   kimap = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kimap-24.08.3.tar.xz";
-      sha256 = "0zrqinc0sr7v1lkvw3l96q7sij0w7grgc9m9fkyky4vy156rp4gj";
-      name = "kimap-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kimap-24.12.0.tar.xz";
+      sha256 = "17ca742vqz6hflq63ybhk3mb1m3x3aszp3559k2z9v1477mz9h77";
+      name = "kimap-24.12.0.tar.xz";
     };
   };
   kio-admin = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kio-admin-24.08.3.tar.xz";
-      sha256 = "0wilwi0z76z0z9351nm6lvkr39gva22kcsy3paz6ypw1j3zvww8f";
-      name = "kio-admin-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kio-admin-24.12.0.tar.xz";
+      sha256 = "0hy922590vv4m4xm1z0bz74d4472p61101ilg65xvidzbl89058f";
+      name = "kio-admin-24.12.0.tar.xz";
     };
   };
   kio-extras = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kio-extras-24.08.3.tar.xz";
-      sha256 = "1ak839b3yalw6qyn0rsz7hl3l30ix09p2wigp8qcg9gjw8bmf5zl";
-      name = "kio-extras-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kio-extras-24.12.0.tar.xz";
+      sha256 = "1i7jbpqlyd9vfn86xb8wanzmk7gbsdpyyg74rmjhscki6xzyfcai";
+      name = "kio-extras-24.12.0.tar.xz";
     };
   };
   kio-gdrive = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kio-gdrive-24.08.3.tar.xz";
-      sha256 = "1vg5xls9pm9pz9psbr89fj9ffsz2vqq4amwqjqv0f1zk726hqqzq";
-      name = "kio-gdrive-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kio-gdrive-24.12.0.tar.xz";
+      sha256 = "0xglb1af94rzc5xdfiyxcjawsjqd96czhj2qkdyp9cx1iis5b276";
+      name = "kio-gdrive-24.12.0.tar.xz";
     };
   };
   kio-zeroconf = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kio-zeroconf-24.08.3.tar.xz";
-      sha256 = "1150ly125zky7g4yx9wrwq1gzhk20zxaq4knr1csvhcgdh7q4qnd";
-      name = "kio-zeroconf-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kio-zeroconf-24.12.0.tar.xz";
+      sha256 = "0dm4y6r737hpk62awad6kdpmcx5lc1lflk97x2z1qvzvyz9rm1r0";
+      name = "kio-zeroconf-24.12.0.tar.xz";
     };
   };
   kirigami-gallery = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kirigami-gallery-24.08.3.tar.xz";
-      sha256 = "1n3xq46f5xs1c30hsw5849hphzr9fsxxml6mp1fi14hrj2zgn82i";
-      name = "kirigami-gallery-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kirigami-gallery-24.12.0.tar.xz";
+      sha256 = "1kj7rg7rc8dd6pyg5lkqh1xfs6nfzcgxcpj3r3jp7dzl90v6pdp2";
+      name = "kirigami-gallery-24.12.0.tar.xz";
     };
   };
   kiriki = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kiriki-24.08.3.tar.xz";
-      sha256 = "0xs7bpg55ym6d6js488j0hpg1x2dn2bbqcsj866hnsc3phxrhd8a";
-      name = "kiriki-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kiriki-24.12.0.tar.xz";
+      sha256 = "1sxx1i1lhag67a10yqxxlbcv5pkw00lwkl98hbabyvaxg135shz5";
+      name = "kiriki-24.12.0.tar.xz";
     };
   };
   kiten = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kiten-24.08.3.tar.xz";
-      sha256 = "08133r5aqnkimh450cgbv3mndpin7kgbdvryw99pfv6s7hb1z0s2";
-      name = "kiten-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kiten-24.12.0.tar.xz";
+      sha256 = "1vm86w2590ws082vnbzfp2ypf6jipg5l9gzf5pk1h6ws5cw77r40";
+      name = "kiten-24.12.0.tar.xz";
     };
   };
   kitinerary = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kitinerary-24.08.3.tar.xz";
-      sha256 = "0jyirycgz99lsx4lf3g0f35fymplmk8aycj4v5q4gqlk7h84vzzh";
-      name = "kitinerary-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kitinerary-24.12.0.tar.xz";
+      sha256 = "1ixmh9pw6z9g7cplgn2b20pfiyh06aa7lhx4c780p66fbfd364ac";
+      name = "kitinerary-24.12.0.tar.xz";
     };
   };
   kjournald = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kjournald-24.08.3.tar.xz";
-      sha256 = "06qcqnzzqqwgfsbjr5619npyg099n26xwqhq821w66zbv8dhhxdg";
-      name = "kjournald-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kjournald-24.12.0.tar.xz";
+      sha256 = "1jzfxa044p1akclvsjrcyiqlgpns6czwhxr7xkmhlp382mybdlv4";
+      name = "kjournald-24.12.0.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kjumpingcube-24.08.3.tar.xz";
-      sha256 = "0ifr0n1c7rqmmhz4zq1g7zqg84fn3llw8466haab2pva2rxr9i53";
-      name = "kjumpingcube-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kjumpingcube-24.12.0.tar.xz";
+      sha256 = "0c625jfi8951i688n4qgl70jwn9gr358iik8lls1yryar4210dsc";
+      name = "kjumpingcube-24.12.0.tar.xz";
     };
   };
   kldap = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kldap-24.08.3.tar.xz";
-      sha256 = "131611x9ddf09g05rn6p48pzr4ipgripfpayn8l7bn5b2zl5q00y";
-      name = "kldap-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kldap-24.12.0.tar.xz";
+      sha256 = "14dbz6vrmnk516417dkfc2r2jv3hm6kiq0pb2rzjvi11mjg13h3r";
+      name = "kldap-24.12.0.tar.xz";
     };
   };
   kleopatra = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kleopatra-24.08.3.tar.xz";
-      sha256 = "06kgk49bwsnk74vi80kqzpgyry2l0hsg5247b9blkp460amwdkjf";
-      name = "kleopatra-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kleopatra-24.12.0.tar.xz";
+      sha256 = "0i80bqxf2rigfp7b8bnc7llvl9wk8wk5awh4s3qaj4hq6gi2wz1m";
+      name = "kleopatra-24.12.0.tar.xz";
     };
   };
   klettres = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/klettres-24.08.3.tar.xz";
-      sha256 = "17hy1b39fliijnwcrffh1x2vra600lk9xf8kqp9wr5aq9ckk197s";
-      name = "klettres-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/klettres-24.12.0.tar.xz";
+      sha256 = "1fqswyghr5zypr8b35rbv9sgc6r5163fymw3yndhnsvgfh02j29q";
+      name = "klettres-24.12.0.tar.xz";
     };
   };
   klickety = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/klickety-24.08.3.tar.xz";
-      sha256 = "00ilb7z4zfr64waqb1hkizly653cabq59y88yx0m1k1fnb5kgmi2";
-      name = "klickety-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/klickety-24.12.0.tar.xz";
+      sha256 = "1hl64miasv9rb6r5y8fcwhqpf2ldnliqhbk3pixq0k75g6qc9zhy";
+      name = "klickety-24.12.0.tar.xz";
     };
   };
   klines = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/klines-24.08.3.tar.xz";
-      sha256 = "1qvqlyr3f5dwdlvlm6wqcyz7p6pfnx953cq2l9331kc9h5748d13";
-      name = "klines-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/klines-24.12.0.tar.xz";
+      sha256 = "151rnblx8sa96305b2rwgz2rp27fyyk7zq5v1m62ap3pylnfgg0v";
+      name = "klines-24.12.0.tar.xz";
     };
   };
   kmag = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmag-24.08.3.tar.xz";
-      sha256 = "1ilyhvb38rs1rhzyhka1z7c9g5b6p38d3vaxv4kd4y5xphsn3vk9";
-      name = "kmag-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmag-24.12.0.tar.xz";
+      sha256 = "1fh46fhlkyzz8f0s4fsbbb24jsnka35smhn7i5yv1azxsnzxbmpf";
+      name = "kmag-24.12.0.tar.xz";
     };
   };
   kmahjongg = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmahjongg-24.08.3.tar.xz";
-      sha256 = "0nc6zdsmdaqq7k3rmjpxf8v04br3dzrsplk5hl6q7g2filrmr48x";
-      name = "kmahjongg-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmahjongg-24.12.0.tar.xz";
+      sha256 = "0s2hi91y20m7cnd63i57j3nvs7dkfvlb7091vamgjv7m6cnjl57b";
+      name = "kmahjongg-24.12.0.tar.xz";
     };
   };
   kmail = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmail-24.08.3.tar.xz";
-      sha256 = "0aj685h2ir1n3ly2njspmmj9j2p2dqvq0c96mcx4ajrfaspilqjn";
-      name = "kmail-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmail-24.12.0.tar.xz";
+      sha256 = "1yh2hss7avvymnlybc5h79mm8dj4s0va5af0ry5r4fzjswcbik2m";
+      name = "kmail-24.12.0.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmail-account-wizard-24.08.3.tar.xz";
-      sha256 = "08c58mv5az4kxb79j4k7khz779709kpx3a2dh29a96rw8ihxd5af";
-      name = "kmail-account-wizard-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmail-account-wizard-24.12.0.tar.xz";
+      sha256 = "0yw5d7ximzc28myda3wksx3cq6vhas7kpwb0kq1lshhbs4q7gwbq";
+      name = "kmail-account-wizard-24.12.0.tar.xz";
     };
   };
   kmailtransport = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmailtransport-24.08.3.tar.xz";
-      sha256 = "0s9f6s8ildwidhn07laach0j9m0kqf8al9j0skp56xs4vw1gl6mv";
-      name = "kmailtransport-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmailtransport-24.12.0.tar.xz";
+      sha256 = "0ihqd74q556sk1mkib3dssy01zkd00wsmjdxxz7jr1avnhvjlm3z";
+      name = "kmailtransport-24.12.0.tar.xz";
     };
   };
   kmbox = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmbox-24.08.3.tar.xz";
-      sha256 = "0asiwcfyigy0x7bnwirsr88nbarb82vqxmyvh2f8kyi6lcd5kbj2";
-      name = "kmbox-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmbox-24.12.0.tar.xz";
+      sha256 = "0wffz4qyn5698syzlrwiqc8mxrjp25a9w1kj4pgf178zkixzfsr4";
+      name = "kmbox-24.12.0.tar.xz";
     };
   };
   kmime = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmime-24.08.3.tar.xz";
-      sha256 = "0ivw8f0kc33v5z1i34dkar6dpy6j2h635ra1lzhd6kx9scy1zwhp";
-      name = "kmime-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmime-24.12.0.tar.xz";
+      sha256 = "1kq4jyxrwcmx94nj8x4n54dnikp293bhhavqj8bzir26dvwva9lz";
+      name = "kmime-24.12.0.tar.xz";
     };
   };
   kmines = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmines-24.08.3.tar.xz";
-      sha256 = "1fiikkk2bbipp975m5bzgd0xbw0iv1mj0nq5nb2rs2n19g4khbkr";
-      name = "kmines-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmines-24.12.0.tar.xz";
+      sha256 = "0ny7np878xnw49p193vjma3g7mxv9a6pa3qs6shcimfkmapxk03c";
+      name = "kmines-24.12.0.tar.xz";
     };
   };
   kmix = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmix-24.08.3.tar.xz";
-      sha256 = "0wgg657vlnn9b9d0b8c0lfzn5v997r7mlnrpvajbc06kwpd7cwd6";
-      name = "kmix-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmix-24.12.0.tar.xz";
+      sha256 = "1clprxf90147x4di2wda2li8yyvdrf73ra1dqcmjqxd72a2r4mqh";
+      name = "kmix-24.12.0.tar.xz";
     };
   };
   kmousetool = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmousetool-24.08.3.tar.xz";
-      sha256 = "169bxlz205js32vwzmkbaim5ndnx8nq93n5lq24ck13mkgslpxnw";
-      name = "kmousetool-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmousetool-24.12.0.tar.xz";
+      sha256 = "1ndri37q7s6dn5bxzmmch87qdnnxnxylk49xmizq36ibdbjlfy0h";
+      name = "kmousetool-24.12.0.tar.xz";
     };
   };
   kmouth = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmouth-24.08.3.tar.xz";
-      sha256 = "0kclp04d5l5ww1h23bbr32qfd3fdp5q4ii8f9pbg6lwmr7cf1gnj";
-      name = "kmouth-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmouth-24.12.0.tar.xz";
+      sha256 = "1bqlx2n6mh9dry7dy87dvsl9pj70ljbhi8ipqc1fwbc6v0k4a6l5";
+      name = "kmouth-24.12.0.tar.xz";
     };
   };
   kmplot = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kmplot-24.08.3.tar.xz";
-      sha256 = "0sfl2q00pr9b6dgyp9q76mrm348yf638nkcsxs3182pw5vb0k2lb";
-      name = "kmplot-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kmplot-24.12.0.tar.xz";
+      sha256 = "11c1j441rm569150c6wn6jlswnn71nq93md4jpqpz77iy3kdklmd";
+      name = "kmplot-24.12.0.tar.xz";
     };
   };
   knavalbattle = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/knavalbattle-24.08.3.tar.xz";
-      sha256 = "015yncmx80p6mj9q2990ca0c27dhr0yxz8w2a15y9lsn4qf6izkz";
-      name = "knavalbattle-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/knavalbattle-24.12.0.tar.xz";
+      sha256 = "02x3nxw3zmncmac2n0w1diaslb3xgfhy8z1063m6cvng6a2j4fqy";
+      name = "knavalbattle-24.12.0.tar.xz";
     };
   };
   knetwalk = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/knetwalk-24.08.3.tar.xz";
-      sha256 = "0gfwic82jwpxjqka1j2g89iir4bdc36z5yhcir5hyvk68iwkyiz1";
-      name = "knetwalk-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/knetwalk-24.12.0.tar.xz";
+      sha256 = "0530ad6i4kxnj5wnn4kr11grcgdfdbrammmaw8cac5xrcwgwycxr";
+      name = "knetwalk-24.12.0.tar.xz";
     };
   };
   knights = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/knights-24.08.3.tar.xz";
-      sha256 = "12yvwb8qipp5h2v23a6xfnjazxwhz65jn9ffqiamr3iqqg0grpyy";
-      name = "knights-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/knights-24.12.0.tar.xz";
+      sha256 = "16qk32npy6g7rk56rnn3f5w23axvh10wvymgvyai7dx8fz757lmg";
+      name = "knights-24.12.0.tar.xz";
     };
   };
   koko = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/koko-24.08.3.tar.xz";
-      sha256 = "1b704ya5dzrg5lxc9y91aa79cc29yn7n3rh40h0i8mbi7mw6rakz";
-      name = "koko-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/koko-24.12.0.tar.xz";
+      sha256 = "0yk4jh3wp2f055hz9ncfjkmkpc4cxf1f2dran2p0hmikvvlvkddb";
+      name = "koko-24.12.0.tar.xz";
     };
   };
   kolf = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kolf-24.08.3.tar.xz";
-      sha256 = "1m7m2kdrf77fkap913rphs9gcism9xs2b2rp9fm0yrx2mx4wnaax";
-      name = "kolf-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kolf-24.12.0.tar.xz";
+      sha256 = "1bwpr62dyi7h2gqrzd8q4wb088jncmn5fvwp9rvi4nm4wp1wmrvn";
+      name = "kolf-24.12.0.tar.xz";
     };
   };
   kollision = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kollision-24.08.3.tar.xz";
-      sha256 = "1fha9g3341qwfzfhqyf1245bjg1j38aq0j925hblh3x4066v94i5";
-      name = "kollision-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kollision-24.12.0.tar.xz";
+      sha256 = "12g77sjy553980r66p3srlbz0df4wcgaggx2p23b85yzb00ijp5g";
+      name = "kollision-24.12.0.tar.xz";
     };
   };
   kolourpaint = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kolourpaint-24.08.3.tar.xz";
-      sha256 = "0nzip8vbk8dj7jlyr4kg2jxc2rri0rfiagv55kwyqsqh7vwzikqf";
-      name = "kolourpaint-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kolourpaint-24.12.0.tar.xz";
+      sha256 = "072q7i2x5869db8n4q0wb60d5yw6yjd0bcy54f55a1ywjjfp0xbj";
+      name = "kolourpaint-24.12.0.tar.xz";
     };
   };
   kompare = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kompare-24.08.3.tar.xz";
-      sha256 = "0bi8kk2wzpdygwvrza25bq27xm6zfi3i345p399dafa5dq7ng5sz";
-      name = "kompare-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kompare-24.12.0.tar.xz";
+      sha256 = "0xirkvsm7krll3i5cl20isjlh21sihlifw5k126n7y912s63ab93";
+      name = "kompare-24.12.0.tar.xz";
     };
   };
   kongress = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kongress-24.08.3.tar.xz";
-      sha256 = "1qk3bnqv1rp9fnjw5zzxnii90m63p370z0knbipvyc0sz7klbx27";
-      name = "kongress-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kongress-24.12.0.tar.xz";
+      sha256 = "0mv9a01pnhfgh1zpcqp416v66sbwhcv2vmik0z0ypg0fjnxx7czz";
+      name = "kongress-24.12.0.tar.xz";
     };
   };
   konqueror = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/konqueror-24.08.3.tar.xz";
-      sha256 = "1l0557bgh8f6w9zi09cym19i3d7g5j488fzxmq6sac080zw2zsld";
-      name = "konqueror-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/konqueror-24.12.0.tar.xz";
+      sha256 = "0s4yr79cb8l8dx0dq6m9qq39p85kzv9g374130r40n5569xx3j5h";
+      name = "konqueror-24.12.0.tar.xz";
     };
   };
   konquest = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/konquest-24.08.3.tar.xz";
-      sha256 = "13c7r7v7l6caafi3ivwhdmqiwj5m5lx92v8nhkjy13vp8bzk23pz";
-      name = "konquest-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/konquest-24.12.0.tar.xz";
+      sha256 = "1s9zby5q1d8q23cxzq6p5jp67sv18rvx45xp2sqm422303qa7gsj";
+      name = "konquest-24.12.0.tar.xz";
     };
   };
   konsole = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/konsole-24.08.3.tar.xz";
-      sha256 = "1njqa33bgxhy9av0dr7yh4xz7iqw5whr9g55v6gm8l40xfkrhx38";
-      name = "konsole-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/konsole-24.12.0.tar.xz";
+      sha256 = "0m0sn9bw0f0q6mc8v506yfnzj6zdcdnvy46nmzz8sczydx6k8pr5";
+      name = "konsole-24.12.0.tar.xz";
     };
   };
   kontact = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kontact-24.08.3.tar.xz";
-      sha256 = "11jqn33j0yrvaz8d3bs22p069ladd5z6qpdsqwdnhi97fl45f8ha";
-      name = "kontact-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kontact-24.12.0.tar.xz";
+      sha256 = "0cqpljh7bc8k8m8qhlhczxqfzs2g3slbcgl8h5j8r5p77x9sj51w";
+      name = "kontact-24.12.0.tar.xz";
     };
   };
   kontactinterface = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kontactinterface-24.08.3.tar.xz";
-      sha256 = "0982np07c9ph1xcn183623mfrxrx7dbfhk045y701xzhv4mircds";
-      name = "kontactinterface-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kontactinterface-24.12.0.tar.xz";
+      sha256 = "1f4r6zc0pli7m6ygzyrpn4gf4zn5yjks7izw66y0yhiw13b0495s";
+      name = "kontactinterface-24.12.0.tar.xz";
     };
   };
   kontrast = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kontrast-24.08.3.tar.xz";
-      sha256 = "1hgr9k16555sc6x2fhz0m1p3dh3zasigi2qjlbsgjc6jfsam8gf3";
-      name = "kontrast-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kontrast-24.12.0.tar.xz";
+      sha256 = "0173gii4w731xdf2sdhl03z9vhj1ivq2bkn7xn2k82jssn716a1m";
+      name = "kontrast-24.12.0.tar.xz";
     };
   };
   konversation = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/konversation-24.08.3.tar.xz";
-      sha256 = "0nxkgh2cl4zgj61n4v41m4zbci7rb9q0iyzy9lhrbs6gj14adxbm";
-      name = "konversation-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/konversation-24.12.0.tar.xz";
+      sha256 = "126dlfjr5r047z4v7z3qmbvji0rvfr88a9y92bl0kg3jhfkq100y";
+      name = "konversation-24.12.0.tar.xz";
     };
   };
   kopeninghours = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kopeninghours-24.08.3.tar.xz";
-      sha256 = "1d5fkknqj01blza51pl58qxrw9b09a9wma9ca2my11wqmva80y44";
-      name = "kopeninghours-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kopeninghours-24.12.0.tar.xz";
+      sha256 = "0mh6dkmi92l2vwxbwkhzr1s5k85yz27cwf2rxya6fc20qaw9vlhn";
+      name = "kopeninghours-24.12.0.tar.xz";
     };
   };
   korganizer = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/korganizer-24.08.3.tar.xz";
-      sha256 = "0q4zssc092g61v0lzccb01v8crqvqg1f5f57wgsd7278zql51smb";
-      name = "korganizer-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/korganizer-24.12.0.tar.xz";
+      sha256 = "0ijpix6m5c2x1ixr0jsjhmxfj2j9gaw3vcnk8xlp1h4y8rdwlh53";
+      name = "korganizer-24.12.0.tar.xz";
     };
   };
   kosmindoormap = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kosmindoormap-24.08.3.tar.xz";
-      sha256 = "1ybj9a8r25wbbrwlh2y2799jhf9l5bh9v33xiy1gbw15qp65ks1p";
-      name = "kosmindoormap-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kosmindoormap-24.12.0.tar.xz";
+      sha256 = "1h9nlfk1lj9ha0swlsnd65i7nf3nrhmxvkfxix26irdqvbc4i9pj";
+      name = "kosmindoormap-24.12.0.tar.xz";
     };
   };
   kpat = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kpat-24.08.3.tar.xz";
-      sha256 = "06wc51w14q5fsl0hw0sk28fx81wzy4qchd0nqvbfky0fgl55w3vy";
-      name = "kpat-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kpat-24.12.0.tar.xz";
+      sha256 = "00lb2casnp4xm8y7nhk936sawlmys90barb07psvfxr75pkfpqsb";
+      name = "kpat-24.12.0.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kpimtextedit-24.08.3.tar.xz";
-      sha256 = "150gq6vgmrr16kx80fq9f17s80kvmqhpm80p52ykw8nx7y8fw93x";
-      name = "kpimtextedit-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kpimtextedit-24.12.0.tar.xz";
+      sha256 = "0mbzxxrdj6h2v7m4l8ajjmn05girrmmyvzvvy1z03wws66k6by1z";
+      name = "kpimtextedit-24.12.0.tar.xz";
     };
   };
   kpkpass = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kpkpass-24.08.3.tar.xz";
-      sha256 = "0j7a8gncrr4pfn0dwc5pkni51r1snc9irrpip6jxa4np26fjmkms";
-      name = "kpkpass-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kpkpass-24.12.0.tar.xz";
+      sha256 = "0jy24r7fc9smkj51icb09ils7lij80nfxw38mjrhjkw45qi2lgw0";
+      name = "kpkpass-24.12.0.tar.xz";
     };
   };
   kpmcore = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kpmcore-24.08.3.tar.xz";
-      sha256 = "09f27v7s4gz86l8lrm4lf41bkw1rnixjjqd5z1p5jswp8yni0ais";
-      name = "kpmcore-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kpmcore-24.12.0.tar.xz";
+      sha256 = "1sv1ahhan8ll34l49fxw989cmrx4sbaqcvwn3q1ia3v809cjdk6g";
+      name = "kpmcore-24.12.0.tar.xz";
     };
   };
   kpublictransport = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kpublictransport-24.08.3.tar.xz";
-      sha256 = "1zb4pkba9rrh7n7w3kvpbxniq54gvf9x71g5x67006fwqvbvhn33";
-      name = "kpublictransport-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kpublictransport-24.12.0.tar.xz";
+      sha256 = "0l1jd0n7w9l7llqjhfay462s47i0h80bdj6j8wyp7r8rh94zkq5i";
+      name = "kpublictransport-24.12.0.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kqtquickcharts-24.08.3.tar.xz";
-      sha256 = "1yvp31cdy6cwh6dzrh91ic5x6cxay3rjhdxkljpwj0h7v0s5kn23";
-      name = "kqtquickcharts-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kqtquickcharts-24.12.0.tar.xz";
+      sha256 = "1s9ha3l6zw8d9sp55g76py6gc00bgsn0ak2xswz5sn0jkdjvjbqy";
+      name = "kqtquickcharts-24.12.0.tar.xz";
     };
   };
   krdc = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/krdc-24.08.3.tar.xz";
-      sha256 = "1w0ah69yvrvklwv8l3hv6jgh86j7qf9h375gkkjaw0j78c4a811g";
-      name = "krdc-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/krdc-24.12.0.tar.xz";
+      sha256 = "15n2j2160mr4x8icx0qxwhsrw3qpdfc09sbpv8xv4jqka1560x3i";
+      name = "krdc-24.12.0.tar.xz";
     };
   };
   krecorder = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/krecorder-24.08.3.tar.xz";
-      sha256 = "0y6kzqy9bfa4rgb3jaq59dr0zfd0c1q2lymjh5rzmhivd68pfsak";
-      name = "krecorder-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/krecorder-24.12.0.tar.xz";
+      sha256 = "1wmarj09syrbvwhg1g8wzarz95xg1yhan9kmj01pbzcmzz39qk5b";
+      name = "krecorder-24.12.0.tar.xz";
     };
   };
   kreversi = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kreversi-24.08.3.tar.xz";
-      sha256 = "0w3zal8dvlsx56ykfh9yvpv8kaznigjlxlqa0b7cm33bz85x6dl4";
-      name = "kreversi-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kreversi-24.12.0.tar.xz";
+      sha256 = "0ghx2d36qxzrm20p8n7s04j9l133f9pkd313vj28jczc2j5rycgh";
+      name = "kreversi-24.12.0.tar.xz";
     };
   };
   krfb = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/krfb-24.08.3.tar.xz";
-      sha256 = "0zlckbi0dchg285anf8rg061g6l5shmhxqq5chq6rnvb6n3i6qjb";
-      name = "krfb-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/krfb-24.12.0.tar.xz";
+      sha256 = "1x29dnx8vj7b5ajmwvacwn4g7z6wwzcbdc2gbiscvi7x2fspx4am";
+      name = "krfb-24.12.0.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kross-interpreters-24.08.3.tar.xz";
-      sha256 = "1wmh2amba3zyjimqx2djh0lfagjw3ql3251qy2idbwdg4vqk840r";
-      name = "kross-interpreters-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kross-interpreters-24.12.0.tar.xz";
+      sha256 = "0a9mvklxg0nafy7kgblwhshjvn08wbi1l7188kgnq0xzg761a98s";
+      name = "kross-interpreters-24.12.0.tar.xz";
     };
   };
   kruler = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kruler-24.08.3.tar.xz";
-      sha256 = "1inmxi2chzh6k5vhprixfnbmw4y1y8q0xji5xkyjxszxv4f8iih5";
-      name = "kruler-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kruler-24.12.0.tar.xz";
+      sha256 = "0p3w3k50s55icmaxlh8nrjlqdiy9m3pf77qpix5si334r6vxa8nm";
+      name = "kruler-24.12.0.tar.xz";
     };
   };
   ksanecore = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ksanecore-24.08.3.tar.xz";
-      sha256 = "1ypgzrcawh19hfkzm2i02sbjh6h48nacrp72463ndgwafvp43ckr";
-      name = "ksanecore-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ksanecore-24.12.0.tar.xz";
+      sha256 = "0a888i3xirxwm5vr6rmcbp2wgg9pprd1k236nag8d6xyhb8palix";
+      name = "ksanecore-24.12.0.tar.xz";
     };
   };
   kshisen = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kshisen-24.08.3.tar.xz";
-      sha256 = "0ii526004gr7zigb7dbh6d7byj8lw74r65gd0nj61h0zvdi6xpgv";
-      name = "kshisen-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kshisen-24.12.0.tar.xz";
+      sha256 = "0yr6gk1jji9xjahl38zab5q6gkr22lc2vspbp356sg2pl0a9j3n5";
+      name = "kshisen-24.12.0.tar.xz";
     };
   };
   ksirk = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ksirk-24.08.3.tar.xz";
-      sha256 = "19i8y30fdjnmhmzhmjnd2an2v48p9gdb1yl9qpjbqn9kfhmj16s4";
-      name = "ksirk-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ksirk-24.12.0.tar.xz";
+      sha256 = "0z09wax5a3f1pmzy98pvskb6k10l3mfcg24srhf0jfzgll4g630b";
+      name = "ksirk-24.12.0.tar.xz";
     };
   };
   ksmtp = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ksmtp-24.08.3.tar.xz";
-      sha256 = "1da11sbdny7hlnaylyddhaxjxch5vjrmniz0m7b2rh80w335d5sn";
-      name = "ksmtp-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ksmtp-24.12.0.tar.xz";
+      sha256 = "0w25iiwgq3j62d1i2759cwx0ks44lpksivx3xcm9n6apvmp4kfbz";
+      name = "ksmtp-24.12.0.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ksnakeduel-24.08.3.tar.xz";
-      sha256 = "1nyysxcnc2h0n842zzna8vjsvcfx46x15qy2whizali9n4ikaypl";
-      name = "ksnakeduel-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ksnakeduel-24.12.0.tar.xz";
+      sha256 = "123idd1x03q0jyvlv9ww9253rnl3ifj359873la6l4yrm6yz2x52";
+      name = "ksnakeduel-24.12.0.tar.xz";
     };
   };
   kspaceduel = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kspaceduel-24.08.3.tar.xz";
-      sha256 = "0kwgvahq3q8512vjydy3ppsm6lsrvk1khbks1hbfzaf77fpiad2r";
-      name = "kspaceduel-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kspaceduel-24.12.0.tar.xz";
+      sha256 = "0jw02vpi9w6y252ddlhfha5108a2s1lc6n8d90maixi0z54nw8wx";
+      name = "kspaceduel-24.12.0.tar.xz";
     };
   };
   ksquares = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ksquares-24.08.3.tar.xz";
-      sha256 = "121fimsah3rdzyhx43dy793kkvvvfw072cm3zdrmskk067q23y9m";
-      name = "ksquares-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ksquares-24.12.0.tar.xz";
+      sha256 = "1769adxkx49wyas3svv5c1fsmh2428sc0s3bggirb7vggah8041m";
+      name = "ksquares-24.12.0.tar.xz";
     };
   };
   ksudoku = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ksudoku-24.08.3.tar.xz";
-      sha256 = "0acnd8756w7q3ysj19k190bvdqdg9bv1bgcnms8d46wi2fbhqc82";
-      name = "ksudoku-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ksudoku-24.12.0.tar.xz";
+      sha256 = "0n8jmpr891kd2x9hilv287vwn8vzl88gisiv03nkmzxj06079arw";
+      name = "ksudoku-24.12.0.tar.xz";
     };
   };
   ksystemlog = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ksystemlog-24.08.3.tar.xz";
-      sha256 = "1wjrpg4xk2bxxshc4al8l4hzx0zin1ymik7a85clqm0fcn04wn1y";
-      name = "ksystemlog-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ksystemlog-24.12.0.tar.xz";
+      sha256 = "0flqygxz54586fjkw3840372rm79nf8299f0lvcr5a3n9kxywc8v";
+      name = "ksystemlog-24.12.0.tar.xz";
     };
   };
   kteatime = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kteatime-24.08.3.tar.xz";
-      sha256 = "08cc0f2ihm315crbynaz8k76s0cylrl9j1ixx5abp60afc8wvhf5";
-      name = "kteatime-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kteatime-24.12.0.tar.xz";
+      sha256 = "1hgdfxwnycdpbx1rl7qna1xln33drlfdf0m8hpqjiiwc0amw2xzb";
+      name = "kteatime-24.12.0.tar.xz";
     };
   };
   ktimer = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ktimer-24.08.3.tar.xz";
-      sha256 = "1x90m6iabdmxdhcr3aibr9s31vymh7q9dhkqjzwz2mg6lqwi1ppj";
-      name = "ktimer-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ktimer-24.12.0.tar.xz";
+      sha256 = "1zsbj7isqrmh68xb26wx6ah19ds9gzk9prbqf1hizm5da7gd2n13";
+      name = "ktimer-24.12.0.tar.xz";
     };
   };
   ktnef = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ktnef-24.08.3.tar.xz";
-      sha256 = "0n68h3y3wzm2wcy8x2shrvflkvkix6s78a96xxbvz6p3gdjj6086";
-      name = "ktnef-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ktnef-24.12.0.tar.xz";
+      sha256 = "0q06vp5nhxv581vx5p89lgwyyw138aixkb71k58mzqppmk97fxha";
+      name = "ktnef-24.12.0.tar.xz";
     };
   };
   ktorrent = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ktorrent-24.08.3.tar.xz";
-      sha256 = "0h5dgk8sashlq44jgqk1f1pjw0yvlskvj1nhl2l1v9axpnyvj19p";
-      name = "ktorrent-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ktorrent-24.12.0.tar.xz";
+      sha256 = "14r9k00zjy0sljkj9g5xwxjxnxnyvz0n1l7mvp3hpjza36nsfq8z";
+      name = "ktorrent-24.12.0.tar.xz";
     };
   };
   ktouch = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ktouch-24.08.3.tar.xz";
-      sha256 = "1q3y28g399cvc5cajb47j14nhi8w5q1r5vd9r0gv8m6lx0nmpa7z";
-      name = "ktouch-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ktouch-24.12.0.tar.xz";
+      sha256 = "0yfv5mp20ka2wzmky92f4am55qiphgh7x9dr3kw9qwc69jzyywfm";
+      name = "ktouch-24.12.0.tar.xz";
     };
   };
   ktrip = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ktrip-24.08.3.tar.xz";
-      sha256 = "1djl461qlimmdg2s2lyalfv3y3dgva3jbw930i42ra9hwdh6py5p";
-      name = "ktrip-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ktrip-24.12.0.tar.xz";
+      sha256 = "1apa2rkqpbj70mpnw3xsq9y01gd8np0w1nvd3yl6ifhf9bk3n9nc";
+      name = "ktrip-24.12.0.tar.xz";
     };
   };
   ktuberling = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/ktuberling-24.08.3.tar.xz";
-      sha256 = "1xfklm5f8yrxsyk79qv64akgn9rbph754lqxalf2g64raq596alf";
-      name = "ktuberling-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/ktuberling-24.12.0.tar.xz";
+      sha256 = "1cgs3zkr1kcjvvmag5fg93nn2ibvxhnh3iij2lxb132xsvffnkvg";
+      name = "ktuberling-24.12.0.tar.xz";
     };
   };
   kturtle = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kturtle-24.08.3.tar.xz";
-      sha256 = "1fbmcj34p7z460qjg4ig6vgjvhn6y2b58pws2kcji15dfzikdn02";
-      name = "kturtle-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kturtle-24.12.0.tar.xz";
+      sha256 = "0k27m458022jgf4ggfz62xqvjmbx3lzpfd9ysd6swsypph7k3hp0";
+      name = "kturtle-24.12.0.tar.xz";
     };
   };
   kubrick = {
-    version = "24.08.3";
+    version = "24.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.12.0/src/kubrick-24.12.0.tar.xz";
+      sha256 = "0pyxm9nncga1j2i0pag3438yasalllcwrppxvnz4i05jncjsm3xm";
+      name = "kubrick-24.12.0.tar.xz";
+    };
+  };
+  kunifiedpush = {
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kubrick-24.08.3.tar.xz";
-      sha256 = "072lhgv5ijym1wd0js28vcjw5bkhy49y2qjd2vmrdl9cggxs6815";
-      name = "kubrick-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kunifiedpush-24.12.0.tar.xz";
+      sha256 = "0kz416fa17i9fw1zb0by9c2zh67g6bzfg9rh0yisyxi3wxpm36ds";
+      name = "kunifiedpush-24.12.0.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kwalletmanager-24.08.3.tar.xz";
-      sha256 = "1gx4n5xqn05i3yr86g2z13qfz5dqyissbw9pl5s1fri7jc6hrgdf";
-      name = "kwalletmanager-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kwalletmanager-24.12.0.tar.xz";
+      sha256 = "15lm8iqkh9bqyla8b2p7v35cq1jqgnjlb2gzxfwwpywyvfmfwasw";
+      name = "kwalletmanager-24.12.0.tar.xz";
     };
   };
   kwave = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kwave-24.08.3.tar.xz";
-      sha256 = "118837lks09hmdg2c01fhjmby0i22smvm2a91g352154qfrihgca";
-      name = "kwave-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kwave-24.12.0.tar.xz";
+      sha256 = "0gn1yjqzlasg99dkpklgfddnbkcbhgq5zb5v7nxxzvzlx9msq7ki";
+      name = "kwave-24.12.0.tar.xz";
     };
   };
   kweather = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kweather-24.08.3.tar.xz";
-      sha256 = "0kdxnnbh8xy13j0bpf2lxpc6c8bnffpfq40pklklrksk96fs181p";
-      name = "kweather-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kweather-24.12.0.tar.xz";
+      sha256 = "0d4sl4p8rpzayc2m0y5da25mrryxa4nw2rkk331nynra127qkjws";
+      name = "kweather-24.12.0.tar.xz";
     };
   };
   kweathercore = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kweathercore-24.08.3.tar.xz";
-      sha256 = "1z9xzl31rfs01ilr1dqgc8v2lrrrh3xkyxajamxsczybalw6g04w";
-      name = "kweathercore-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kweathercore-24.12.0.tar.xz";
+      sha256 = "0nbm5x97mllqrwck15h78fq4pzxwyz9i7afir2lfgq088jphyizk";
+      name = "kweathercore-24.12.0.tar.xz";
     };
   };
   kwordquiz = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/kwordquiz-24.08.3.tar.xz";
-      sha256 = "06ma40x4bjy3krxchc4ydaz48imxgr7drly8rxx7pxnn73105yz2";
-      name = "kwordquiz-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/kwordquiz-24.12.0.tar.xz";
+      sha256 = "12plf0d9x9lqcl2gq8ck2qiab1qn2dv2sx6qj3zfdbxfd1nqfs56";
+      name = "kwordquiz-24.12.0.tar.xz";
     };
   };
   libgravatar = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libgravatar-24.08.3.tar.xz";
-      sha256 = "1qw9kimg1ag5ds94sh8c702q4gl53bvvnr3pynx31vxifh9s2dhn";
-      name = "libgravatar-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libgravatar-24.12.0.tar.xz";
+      sha256 = "0v1xb8wfq5mfii9rsm80d3gp8nnmdafn77ca1vwj6ns3bqvysl7d";
+      name = "libgravatar-24.12.0.tar.xz";
     };
   };
   libkcddb = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkcddb-24.08.3.tar.xz";
-      sha256 = "068vjkprspb3pmargfinlr9sj3127997n0b1a3g4r1nblja5s9y4";
-      name = "libkcddb-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkcddb-24.12.0.tar.xz";
+      sha256 = "0i0rfzmlqhql2q0scdwx5j78n07szyc8wgv1np0p0adygnqg3vkb";
+      name = "libkcddb-24.12.0.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkcompactdisc-24.08.3.tar.xz";
-      sha256 = "0ia110ngsiiyzyp69mf1achkw4fiysdlacb6kiwhp2jny85lhm4d";
-      name = "libkcompactdisc-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkcompactdisc-24.12.0.tar.xz";
+      sha256 = "13mw9y6h8cqgp7nlasmw0vrk56w4qvnihw5nqzmwyfpnpj18bslv";
+      name = "libkcompactdisc-24.12.0.tar.xz";
     };
   };
   libkdcraw = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkdcraw-24.08.3.tar.xz";
-      sha256 = "0m805mi1xvki2a7cfaq0dcaxksv0nw8h95ff6rf3khbdlf0w01pi";
-      name = "libkdcraw-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkdcraw-24.12.0.tar.xz";
+      sha256 = "0p32hbb6pngy5swdz2rskv6mabrbqihwd270ds7j2b9nzmkn0jqb";
+      name = "libkdcraw-24.12.0.tar.xz";
     };
   };
   libkdegames = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkdegames-24.08.3.tar.xz";
-      sha256 = "1vllpx6y06gv8fbvaav3cm0mpc2g2rsbkl798slviy9pcw62xjvb";
-      name = "libkdegames-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkdegames-24.12.0.tar.xz";
+      sha256 = "0rc7d36wq4ykcmd0lv5b9svpmn2nymqnh6z209ync1r5bciyh6fr";
+      name = "libkdegames-24.12.0.tar.xz";
     };
   };
   libkdepim = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkdepim-24.08.3.tar.xz";
-      sha256 = "01gxc1vrgn2m5ryp0bwinbms34pnwf1aypg2idfdyklk6xp390qg";
-      name = "libkdepim-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkdepim-24.12.0.tar.xz";
+      sha256 = "1xy4h9xmwvag49q7iy1w5igfzlwqwh3dpx2i1psrj8w0fzbh7fvv";
+      name = "libkdepim-24.12.0.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkeduvocdocument-24.08.3.tar.xz";
-      sha256 = "1i7iqhvmld1cnwpl65cm8i2aw7mrybp2zhg6lm9965bvyvkx9gyr";
-      name = "libkeduvocdocument-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkeduvocdocument-24.12.0.tar.xz";
+      sha256 = "0v71l8md10lssbggg62s1rjgyrhfx8hyz13lfzqwm8qzmg0flmgq";
+      name = "libkeduvocdocument-24.12.0.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkexiv2-24.08.3.tar.xz";
-      sha256 = "01l9zdnc7k6msi5n2k1zprigcxs22bjhfaczvb94lngv390naf4z";
-      name = "libkexiv2-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkexiv2-24.12.0.tar.xz";
+      sha256 = "1xihcymqzqjhhgsasq8vpxa669sfzlqmh4ag0qf4hzdb2ffr3ir7";
+      name = "libkexiv2-24.12.0.tar.xz";
     };
   };
   libkgapi = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkgapi-24.08.3.tar.xz";
-      sha256 = "0iscpbx507mwmgq6hqbl0qbc3b88inhllbc13wws9pp0bzx5n4xp";
-      name = "libkgapi-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkgapi-24.12.0.tar.xz";
+      sha256 = "1midsi1lm4kphg1iirs21ap5yrpi09agq7q4hgs6mg6x1hvy5lry";
+      name = "libkgapi-24.12.0.tar.xz";
     };
   };
   libkleo = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkleo-24.08.3.tar.xz";
-      sha256 = "1skzzp2dn4l8fgpgnsj15w87z5pv0a0d59983rpc9y5p1dwv4w5y";
-      name = "libkleo-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkleo-24.12.0.tar.xz";
+      sha256 = "0xqhkyp4pva4khpyimmi1viwfkx709szz9693hwcjyz8hr9ph5pr";
+      name = "libkleo-24.12.0.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkmahjongg-24.08.3.tar.xz";
-      sha256 = "1dvgjy7v7q9d4q7b412lfbwpx4g4gnlxj3yrc7hxr96drgsiddzm";
-      name = "libkmahjongg-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkmahjongg-24.12.0.tar.xz";
+      sha256 = "1c0c702xksb41k5a28n9hylky1l5wvwr7h1gibn7ic8l07gjh876";
+      name = "libkmahjongg-24.12.0.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libkomparediff2-24.08.3.tar.xz";
-      sha256 = "0rvsx5ljc5g7vwkmparyfbqz6jh3dn7w4548wbl1wvnmfzn9i47d";
-      name = "libkomparediff2-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libkomparediff2-24.12.0.tar.xz";
+      sha256 = "0ybf1c05hzz2dx1wl01zqwz2sk1ii4cv54hj0jm4agfcimg9swps";
+      name = "libkomparediff2-24.12.0.tar.xz";
     };
   };
   libksane = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libksane-24.08.3.tar.xz";
-      sha256 = "1bz1dmb9snr6q4xq044wyh2dp88ki1n83x89by93g7dcb2j5x1b7";
-      name = "libksane-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libksane-24.12.0.tar.xz";
+      sha256 = "050w3rs20jg2zg80cf28xwl0vgl1y6bk599vg9i0d686g8k7kq1m";
+      name = "libksane-24.12.0.tar.xz";
     };
   };
   libksieve = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libksieve-24.08.3.tar.xz";
-      sha256 = "16dfsd3waqzmn3vi90bxaikh450abnvlljwvafz1v6ys5p5p98kv";
-      name = "libksieve-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libksieve-24.12.0.tar.xz";
+      sha256 = "0wjj0c95vclr6j926y817bpvhg8gs71yhd6imjh0jkg0mzm9k1n4";
+      name = "libksieve-24.12.0.tar.xz";
     };
   };
   libktorrent = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/libktorrent-24.08.3.tar.xz";
-      sha256 = "1z6l0axvarzbis4zdfrfga1s1lfyqk7w6320mw9a51lawy3k492q";
-      name = "libktorrent-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/libktorrent-24.12.0.tar.xz";
+      sha256 = "0l9gyga3ga7k22q3nzsjd7c1aans1if3wf0ms02jjjq0p77fnicd";
+      name = "libktorrent-24.12.0.tar.xz";
     };
   };
   lokalize = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/lokalize-24.08.3.tar.xz";
-      sha256 = "1lln9m37f65173l412kx3240wb4iy501rr1q1dybb52l9bzpbf74";
-      name = "lokalize-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/lokalize-24.12.0.tar.xz";
+      sha256 = "1b65s2c90a4hsd7wy2a98z49h8i3pwdg1prlrafdg00fm10njg5m";
+      name = "lokalize-24.12.0.tar.xz";
     };
   };
   lskat = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/lskat-24.08.3.tar.xz";
-      sha256 = "0m65gqkl2zb271cidqsmwvzzjisncnaf3wxlidg3kf4sbv2hd31f";
-      name = "lskat-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/lskat-24.12.0.tar.xz";
+      sha256 = "1jzs0z95ss0y8x8z7hhrzfz4x0mmb3hfd0wni6a1izdx0czxmwks";
+      name = "lskat-24.12.0.tar.xz";
     };
   };
   mailcommon = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/mailcommon-24.08.3.tar.xz";
-      sha256 = "02k7m5q31jyfv8673vwplm9ihh9f9sq8cl86303ai2m7q9w7ffnq";
-      name = "mailcommon-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/mailcommon-24.12.0.tar.xz";
+      sha256 = "078yrxc0gp82mvhfg9xb2z0gphrysgp47m2j2jpfk4l33318z7j0";
+      name = "mailcommon-24.12.0.tar.xz";
     };
   };
   mailimporter = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/mailimporter-24.08.3.tar.xz";
-      sha256 = "1kaq8db3j7glfvjp9x2k6gxshi4ikr8nz3qmgmk5lcadcjvk06y8";
-      name = "mailimporter-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/mailimporter-24.12.0.tar.xz";
+      sha256 = "14qr007w663g2wvwlc6ja3vchwdpdvg131pbv8ijmggbldsq5vwq";
+      name = "mailimporter-24.12.0.tar.xz";
     };
   };
   marble = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/marble-24.08.3.tar.xz";
-      sha256 = "0w83y8d2v59wrf0g5vrchs754866xnj1y0n2ji2l46qyfjm1yg65";
-      name = "marble-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/marble-24.12.0.tar.xz";
+      sha256 = "0xh5j97rkf6q7kvvyx729pm4mv1g58limd3bi1mx92s2s4sg2ix3";
+      name = "marble-24.12.0.tar.xz";
     };
   };
   markdownpart = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/markdownpart-24.08.3.tar.xz";
-      sha256 = "0ixk2qiqsrhvsrk81c3jiwgh0c5w1r5xynqgwxppq86miy2r49zy";
-      name = "markdownpart-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/markdownpart-24.12.0.tar.xz";
+      sha256 = "1w7qgcxx41aaw68d1ahz0sd6kj743zmif5ig8y0hvdirz82h4ivs";
+      name = "markdownpart-24.12.0.tar.xz";
     };
   };
   massif-visualizer = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/massif-visualizer-24.08.3.tar.xz";
-      sha256 = "1nvjnq9yqlzsxs3wpxhlpadrwf3xls33507l76yrri2piv39mgq5";
-      name = "massif-visualizer-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/massif-visualizer-24.12.0.tar.xz";
+      sha256 = "0bnm3mai7iv5binvclb8kbcw3cc2as12nri239acp4fkhmgvi2kk";
+      name = "massif-visualizer-24.12.0.tar.xz";
     };
   };
   mbox-importer = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/mbox-importer-24.08.3.tar.xz";
-      sha256 = "1ikk7ff58bizrh7p1237wkgcnbackscsq6grfpbpd68ymjqzmzxi";
-      name = "mbox-importer-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/mbox-importer-24.12.0.tar.xz";
+      sha256 = "0wr7igzbiwf4zmwh73nzm2in6kcwq3gkjyka91ccfjm9fnpa9vpc";
+      name = "mbox-importer-24.12.0.tar.xz";
     };
   };
   merkuro = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/merkuro-24.08.3.tar.xz";
-      sha256 = "08lp3wrr8fhl0izq0xyzn5xpzwndj6pwzim461a0z562ns2b8mr0";
-      name = "merkuro-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/merkuro-24.12.0.tar.xz";
+      sha256 = "1aqfybydw7x3zh4c4hby6y67bxdgshyls8nz15ziyi27xk240m9k";
+      name = "merkuro-24.12.0.tar.xz";
     };
   };
   messagelib = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/messagelib-24.08.3.tar.xz";
-      sha256 = "1pfv5wkypvji5kcfbn1ahk48glgjc9b3p1l1856av7vw48gyhz76";
-      name = "messagelib-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/messagelib-24.12.0.tar.xz";
+      sha256 = "1xigr1pmksc4agji94pi74h7frmxlgijsi3i66ihplqjbrdpkzwy";
+      name = "messagelib-24.12.0.tar.xz";
     };
   };
   mimetreeparser = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/mimetreeparser-24.08.3.tar.xz";
-      sha256 = "11139yly68vcnr0rv8fpj56872lzf0rspxmhv86yvlw89j4d0x3s";
-      name = "mimetreeparser-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/mimetreeparser-24.12.0.tar.xz";
+      sha256 = "1dns88pgia5b66b9r228w9wrkndchrwhm1d513zjxcabf2qcx50r";
+      name = "mimetreeparser-24.12.0.tar.xz";
     };
   };
   minuet = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/minuet-24.08.3.tar.xz";
-      sha256 = "182zl0da83z7jzyzq38h56ncr4dr3sbrc2m7d3i7k43dprcjzkvg";
-      name = "minuet-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/minuet-24.12.0.tar.xz";
+      sha256 = "1ngds6906yl8qdkh6rh6dywvkaail93vkdi3qxvdrnxg5b7rf05a";
+      name = "minuet-24.12.0.tar.xz";
     };
   };
   neochat = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/neochat-24.08.3.tar.xz";
-      sha256 = "028ggn7bk6qlnbbdkyl6ivh1ks5cvpjgifca8h65nh5zivv8i2gj";
-      name = "neochat-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/neochat-24.12.0.tar.xz";
+      sha256 = "1dpfc6s0fra3hiafc6yxlqywsczgdb1dw9plsz59hwjvay9853y8";
+      name = "neochat-24.12.0.tar.xz";
     };
   };
   okular = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/okular-24.08.3.tar.xz";
-      sha256 = "16ywzr3vjyil6gh54sn8afd6w91sv0qnz0nxdp2l1mgd08rsp65k";
-      name = "okular-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/okular-24.12.0.tar.xz";
+      sha256 = "1lapbvraa8wk8hsv6dgjd94idc997db2hnzqlf4fhji58260an42";
+      name = "okular-24.12.0.tar.xz";
     };
   };
   palapeli = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/palapeli-24.08.3.tar.xz";
-      sha256 = "1yf5bvnrhmk8v93vf5n97ry282glbf6rad3ljifxj5y1iaxnaffs";
-      name = "palapeli-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/palapeli-24.12.0.tar.xz";
+      sha256 = "0md7nl4wdbfqn8gw6f6dr7f08hmbwbzslcl156y4cx9b72ckj74m";
+      name = "palapeli-24.12.0.tar.xz";
     };
   };
   parley = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/parley-24.08.3.tar.xz";
-      sha256 = "0bfn165rhz0jidw1mgkd5wjin9hdr0nyc7w79166r1vwlv4iar9k";
-      name = "parley-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/parley-24.12.0.tar.xz";
+      sha256 = "0zxn75hx5yb6l2kji5yszgpkg3y9b2jbwgrl6sphvxv8z1r07nlx";
+      name = "parley-24.12.0.tar.xz";
     };
   };
   partitionmanager = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/partitionmanager-24.08.3.tar.xz";
-      sha256 = "1kgrgmhbl0k41ykvr7hmfspfra891rjdww220b2a80qnmjkrngbs";
-      name = "partitionmanager-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/partitionmanager-24.12.0.tar.xz";
+      sha256 = "0yqpzqhh11w8sx0askibflxg5lhnwn26c15zlcxmid77shmi6igj";
+      name = "partitionmanager-24.12.0.tar.xz";
     };
   };
   picmi = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/picmi-24.08.3.tar.xz";
-      sha256 = "1h2sxrdga3vxm9qgbvdcznpics05i12v6yq4v2vvy4yr2wxlj3iv";
-      name = "picmi-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/picmi-24.12.0.tar.xz";
+      sha256 = "0j8mkywxyk4khk6invn3fvxzimkxx9d2qvyyzmzdq5h6fyqg112v";
+      name = "picmi-24.12.0.tar.xz";
     };
   };
   pimcommon = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/pimcommon-24.08.3.tar.xz";
-      sha256 = "0b9v5xbh0i6sky2lwcvlslcmg31fd0dh5qmb9d7m6jsxgw3lghnc";
-      name = "pimcommon-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/pimcommon-24.12.0.tar.xz";
+      sha256 = "097cmp07by901l6wxfc8a9hh968362jpfmy14yk388k1f9h9ijmw";
+      name = "pimcommon-24.12.0.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/pim-data-exporter-24.08.3.tar.xz";
-      sha256 = "0xqrzb52rwf4b5k4lncwj7hhrrdy2z02z5c14zwd8dpi1rj7ra1b";
-      name = "pim-data-exporter-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/pim-data-exporter-24.12.0.tar.xz";
+      sha256 = "0vz0z3qixgqbl19gzbgz586v2bqnaz95gmsvsidrp8jy797h6i6m";
+      name = "pim-data-exporter-24.12.0.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/pim-sieve-editor-24.08.3.tar.xz";
-      sha256 = "1dvfvl3hgp4v70n2i4b5mh0zkyjn1xwxrmh0lf20ywyzxhq6zl80";
-      name = "pim-sieve-editor-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/pim-sieve-editor-24.12.0.tar.xz";
+      sha256 = "1n6dv01lphjddg0bwy444l31f6zg9c8f8hkmg9phczdh7kwsqdqv";
+      name = "pim-sieve-editor-24.12.0.tar.xz";
     };
   };
   plasmatube = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/plasmatube-24.08.3.tar.xz";
-      sha256 = "0g5w59d3ly5rwfjkp92nanfyd3jna3c5clk6max152qmqm6d66z0";
-      name = "plasmatube-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/plasmatube-24.12.0.tar.xz";
+      sha256 = "13klifh28ndzb7cmp5lzj4cdkxxckmb7iyjk48lcxf61dqmlsr9n";
+      name = "plasmatube-24.12.0.tar.xz";
     };
   };
   poxml = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/poxml-24.08.3.tar.xz";
-      sha256 = "1xh6asbh69yr39v9mmhmacy841dxg37ij1q4krkl7akqgwprq2yq";
-      name = "poxml-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/poxml-24.12.0.tar.xz";
+      sha256 = "19gy01jgd7pnsq51cii3y6ccjdsdvghg35yaysnnkpamw3pd2mrl";
+      name = "poxml-24.12.0.tar.xz";
     };
   };
   qmlkonsole = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/qmlkonsole-24.08.3.tar.xz";
-      sha256 = "0al0vijfz2jzrzxgz391z8933zkxrshjrxmgis875ml5li0xvq5m";
-      name = "qmlkonsole-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/qmlkonsole-24.12.0.tar.xz";
+      sha256 = "00xgs64mzspxqfk8q0zma65yzjzfabcwd74fh5gsjr9ndsjsiadv";
+      name = "qmlkonsole-24.12.0.tar.xz";
     };
   };
   rocs = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/rocs-24.08.3.tar.xz";
-      sha256 = "1lf20cxp0pzi0k08d73jhma8ccpf6fxkr2ic82gg0p48jarvqr95";
-      name = "rocs-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/rocs-24.12.0.tar.xz";
+      sha256 = "0ymx9vg2jkl1j474qd9lc964343xb96abqxycpya6zh542n3zfyw";
+      name = "rocs-24.12.0.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/signon-kwallet-extension-24.08.3.tar.xz";
-      sha256 = "13pw1cdc2rbakjyrk3b3zk0w6l6pxnx7sw5bxzy562p81ml5z95i";
-      name = "signon-kwallet-extension-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/signon-kwallet-extension-24.12.0.tar.xz";
+      sha256 = "0f74cvj0qzfsiknxdm9668j8ffhbf91cp0yrgw1jlz468adwmw5a";
+      name = "signon-kwallet-extension-24.12.0.tar.xz";
     };
   };
   skanlite = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/skanlite-24.08.3.tar.xz";
-      sha256 = "1qy5ib15k7hkxgmi7w0ndgca8iyxr6w34mqnnkfkmrsga1x7awhf";
-      name = "skanlite-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/skanlite-24.12.0.tar.xz";
+      sha256 = "1ri2ndx74w1ly76nrxcbwl72p8wipxyfiawmsq2cvkmrr47qbyg4";
+      name = "skanlite-24.12.0.tar.xz";
     };
   };
   skanpage = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/skanpage-24.08.3.tar.xz";
-      sha256 = "0ahg7xyjsw67m57w5s82wrszy092z1vb8bnvnj3rgydx1rmnlx17";
-      name = "skanpage-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/skanpage-24.12.0.tar.xz";
+      sha256 = "0x1ikrpcf3ww8fq0cgckwxb1qd24gmxp5kl5z4qi0spxmnr7d8cz";
+      name = "skanpage-24.12.0.tar.xz";
     };
   };
   skladnik = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/skladnik-24.08.3.tar.xz";
-      sha256 = "1vhf18c224dwz69b21ns5qm1h09lq8xzk7sy3ba174q07d48nzn9";
-      name = "skladnik-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/skladnik-24.12.0.tar.xz";
+      sha256 = "0azj1iqs1n08jf3vy2a3qv65z3ylncqcl9nl9ksjzlq9224lnp0s";
+      name = "skladnik-24.12.0.tar.xz";
     };
   };
   spectacle = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/spectacle-24.08.3.tar.xz";
-      sha256 = "1yvdlsdiz2wp2h7g200a6xdn7i5ziw8yg747mcy5ikbyl1ib8yj4";
-      name = "spectacle-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/spectacle-24.12.0.tar.xz";
+      sha256 = "1qphrlpil68jl1b3zjjjvrzarf34w46vgh5013w2b9qsnsv104h9";
+      name = "spectacle-24.12.0.tar.xz";
     };
   };
   step = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/step-24.08.3.tar.xz";
-      sha256 = "0j34f542h7br4jajz49k58w3bnpcc1qkbznd2pjnv1pb4zjjib0i";
-      name = "step-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/step-24.12.0.tar.xz";
+      sha256 = "0npyjl5afgrhlrp4vngv2s7psv77j8h17333831pb5sz5gha1535";
+      name = "step-24.12.0.tar.xz";
     };
   };
   svgpart = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/svgpart-24.08.3.tar.xz";
-      sha256 = "1pcic29w51r0qr3mg9yvlg4fnyh6blx43ip2pvxpgv701y8x0j8s";
-      name = "svgpart-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/svgpart-24.12.0.tar.xz";
+      sha256 = "0hacd3g6p3jy0ydrsl1326nnhhrr9dkb0jibdg93casq9xb287dc";
+      name = "svgpart-24.12.0.tar.xz";
     };
   };
   sweeper = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/sweeper-24.08.3.tar.xz";
-      sha256 = "07q8vcx45ifkh2fzklhfy8r61dkxcpk18ndnx1akcswqp5zagsd5";
-      name = "sweeper-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/sweeper-24.12.0.tar.xz";
+      sha256 = "18li41pcw5kbf9v6idd4wj8vpk71rbsn0caxn35xyarlaxy8hm1j";
+      name = "sweeper-24.12.0.tar.xz";
     };
   };
   telly-skout = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/telly-skout-24.08.3.tar.xz";
-      sha256 = "0ak2bsr8phksq4cc3x095fjg7j9jc3wckdwa33zxswwbi7gp7ax0";
-      name = "telly-skout-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/telly-skout-24.12.0.tar.xz";
+      sha256 = "0q4mv9gzhrf0mxrmcc541bfn0dqq493y6hxy6aw21cwmhzr1d5v5";
+      name = "telly-skout-24.12.0.tar.xz";
     };
   };
   tokodon = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/tokodon-24.08.3.tar.xz";
-      sha256 = "1f47v5011ybwr9cj86ak5w3qz2m7807956rz887r04cww38myl72";
-      name = "tokodon-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/tokodon-24.12.0.tar.xz";
+      sha256 = "0dx53zi86xijr2lz83j2izskgfwh682cm8dd6ywxaww53h7hdg6y";
+      name = "tokodon-24.12.0.tar.xz";
     };
   };
   umbrello = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/umbrello-24.08.3.tar.xz";
-      sha256 = "0kww7x5ph0c24p1an9fc44bflxidqjip7zjdk08pzjgsrji8dmhn";
-      name = "umbrello-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/umbrello-24.12.0.tar.xz";
+      sha256 = "1rghjcmhyx87bvp80v5jpnx7w1i7zfcxqf8q0dx091qq39gsswmr";
+      name = "umbrello-24.12.0.tar.xz";
     };
   };
   yakuake = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/yakuake-24.08.3.tar.xz";
-      sha256 = "055rz7f5v85iphhqnla59fmz7qvhxjlighyilrn941dqvh5az1x4";
-      name = "yakuake-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/yakuake-24.12.0.tar.xz";
+      sha256 = "0rl409zfp8wsq40zxnmmdcz07gkjpflyjar37qzfa4pk8mvcd1f4";
+      name = "yakuake-24.12.0.tar.xz";
     };
   };
   zanshin = {
-    version = "24.08.3";
+    version = "24.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/24.08.3/src/zanshin-24.08.3.tar.xz";
-      sha256 = "1np6myy0s2anaq94qjd3jc668nc0y18fwjdsw7gzx65yq3i2zll3";
-      name = "zanshin-24.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/24.12.0/src/zanshin-24.12.0.tar.xz";
+      sha256 = "146gyv5mqpqaskw7ckxr793gb2990vcfr3gc9bh0qnsyqxgq513a";
+      name = "zanshin-24.12.0.tar.xz";
     };
   };
 }
diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index 52e01405accd..21c75d7e63ae 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -73,11 +73,6 @@
       "kio",
       "kmime"
     ],
-    "akonadi-notes": [
-      "akonadi",
-      "extra-cmake-modules",
-      "kmime"
-    ],
     "akonadi-search": [
       "akonadi",
       "akonadi-mime",
@@ -6206,4 +6201,4 @@
     ]
   },
   "version": "c8684032"
-}
\ No newline at end of file
+}
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index 240b97f6b81e..3f22d4cced6e 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -125,12 +125,6 @@
     "project_path": "kde/pim/akonadi-mime",
     "repo_path": "pim/akonadi-mime"
   },
-  "akonadi-notes": {
-    "description": "Libraries and daemons to implement note management in Akonadi",
-    "name": "akonadi-notes",
-    "project_path": "kde/pim/akonadi-notes",
-    "repo_path": "pim/akonadi-notes"
-  },
   "akonadi-phabricator-resource": {
     "description": "Synchronize your Phabricator tasks with KOrganizer",
     "name": "akonadi-phabricator-resource",
