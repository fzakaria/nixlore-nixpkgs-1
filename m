From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] perlPackages.Tirex: fix build with recent mapnik
Date: Wed, 26 Feb 2025 15:29:34 +0000
Message-ID: <385277.patch.4cb2498f3f18@nixpkgs.nixlore.dev>
In-Reply-To: <385277@nixpkgs.nixlore.dev>
References: <385277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385277/commits/4cb2498f3f180797b47165ad32198b644e3554e8
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/Tirex/default.nix     | 13 +++++++------
 .../perl-modules/Tirex/use-pkg-config.patch         | 13 +++++++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/perl-modules/Tirex/use-pkg-config.patch

diff --git a/pkgs/development/perl-modules/Tirex/default.nix b/pkgs/development/perl-modules/Tirex/default.nix
index 91138974222e..b043470a7942 100644
--- a/pkgs/development/perl-modules/Tirex/default.nix
+++ b/pkgs/development/perl-modules/Tirex/default.nix
@@ -10,6 +10,7 @@
   mapnik,
   boost,
   nix-update-script,
+  pkg-config,
 }:
 
 buildPerlPackage rec {
@@ -30,12 +31,12 @@ buildPerlPackage rec {
       url = "https://github.com/openstreetmap/tirex/commit/5f131231c9c12e88793afba471b150ca8af8d587.patch";
       hash = "sha256-bnL1ZGy8ZNSZuCRbZn59qRVLg3TL0GjFYnhRKroeVO0=";
     })
-    # Support Mapnik >= v4.0.0 (boost:filesystem no longer indirectly linked)
-    # https://github.com/openstreetmap/tirex/pull/59
-    (fetchpatch {
-      url = "https://github.com/openstreetmap/tirex/commit/137903be9b7b35dde4c7010e65faa16bcf6ad476.patch";
-      hash = "sha256-JDqwWVnzExPwLpzv4LbSmGYah956uko+Zdicahua9oQ=";
-    })
+    # Support Mapnik >= v4.0.0 (no more mapnik-config)
+    ./use-pkg-config.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
   ];
 
   buildInputs = [
diff --git a/pkgs/development/perl-modules/Tirex/use-pkg-config.patch b/pkgs/development/perl-modules/Tirex/use-pkg-config.patch
new file mode 100644
index 000000000000..c9a98307f9cf
--- /dev/null
+++ b/pkgs/development/perl-modules/Tirex/use-pkg-config.patch
@@ -0,0 +1,13 @@
+--- a/backend-mapnik/Makefile
++++ b/backend-mapnik/Makefile
+@@ -1,8 +1,7 @@
+ INSTALLOPTS=-g root -o root
+-CFLAGS += -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64
+-CXXFLAGS = `mapnik-config --cflags` $(CFLAGS)
++CXXFLAGS += `pkg-config --cflags libmapnik` -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64
+ CXXFLAGS += -Wall -Wextra -pedantic -Wredundant-decls -Wdisabled-optimization -Wctor-dtor-privacy -Wnon-virtual-dtor -Woverloaded-virtual -Wsign-promo -Wold-style-cast
+-LDFLAGS= `mapnik-config --libs --ldflags --dep-libs`
++LDFLAGS += `pkg-config --libs libmapnik` -lboost_filesystem
+
+ backend-mapnik: renderd.o metatilehandler.o networklistener.o networkmessage.o networkrequest.o networkresponse.o debuggable.o requesthandler.o
+        $(CXX) -o $@ $^ $(LDFLAGS)
\ No newline at end of file
