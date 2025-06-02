From: "Thomas Heijligen" <src@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnatPackages.gnatprove: Add fsf-15 version
Date: Mon, 02 Jun 2025 15:05:27 +0000
Message-ID: <413254.patch.20fab5e28d29@nixpkgs.nixlore.dev>
In-Reply-To: <413254@nixpkgs.nixlore.dev>
References: <413254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413254/commits/20fab5e28d29142983d91c7a77aed1996cbc5f96
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnatprove/0001-fix-install-fsf-14.patch   | 33 +++++++++++++++++
 .../gnatprove/0001-fix-install-fsf-15.patch   | 35 +++++++++++++++++++
 .../gnatprove/0001-fix-install.patch          | 33 -----------------
 .../ada-modules/gnatprove/default.nix         | 20 ++++++++++-
 4 files changed, 87 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-14.patch
 create mode 100644 pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-15.patch
 delete mode 100644 pkgs/development/ada-modules/gnatprove/0001-fix-install.patch

diff --git a/pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-14.patch b/pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-14.patch
new file mode 100644
index 000000000000..d6911fb9a56a
--- /dev/null
+++ b/pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-14.patch
@@ -0,0 +1,33 @@
+From 7458110cc50d91cb7833b2abd232faca52865566 Mon Sep 17 00:00:00 2001
+From: Thomas Heijligen <src@posteo.de>
+Date: Tue, 21 May 2024 22:02:09 +0000
+Subject: [PATCH] fix install
+
+---
+ Makefile | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/Makefile b/Makefile
+index 4950b2d5cc..9d9358ad08 100644
+--- a/Makefile
++++ b/Makefile
+@@ -106,11 +106,11 @@ install:
+ 	$(CP) share/spark/theories/*why $(THEORIESDIR)
+ 	$(CP) share/spark/theories/*mlw $(THEORIESDIR)
+ 	$(CP) share/spark/runtimes/README $(RUNTIMESDIR)
+-	@echo "Generate Coq files by preprocessing context files:"
+-	$(MAKE) -C include generate
+-	$(CP) include/src/*.ad? $(INCLUDEDIR)
+-	$(CP) include/*.gpr $(LIBDIR)
+-	$(CP) include/proof $(LIBDIR)
++	#@echo "Generate Coq files by preprocessing context files:"
++	#$(MAKE) -C include generate
++	#$(CP) include/src/*.ad? $(INCLUDEDIR)
++	#$(CP) include/*.gpr $(LIBDIR)
++	#$(CP) include/proof $(LIBDIR)
+ 
+ doc: $(DOC)
+ 
+-- 
+2.44.0
+
diff --git a/pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-15.patch b/pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-15.patch
new file mode 100644
index 000000000000..eebd974ebffc
--- /dev/null
+++ b/pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-15.patch
@@ -0,0 +1,35 @@
+From fc15667c867a96887c8c37faf9cc7480f04e6bc5 Mon Sep 17 00:00:00 2001
+From: Thomas Heijligen <src@posteo.de>
+Date: Mon, 2 Jun 2025 14:52:57 +0200
+Subject: [PATCH] fix install
+
+---
+ Makefile | 12 ++++++------
+ 1 file changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/Makefile b/Makefile
+index 03a1da5c31..b70fbec613 100644
+--- a/Makefile
++++ b/Makefile
+@@ -107,12 +107,12 @@ install:
+ 	$(CP) share/spark/theories/*why $(THEORIESDIR)
+ 	$(CP) share/spark/theories/*mlw $(THEORIESDIR)
+ 	$(CP) share/spark/runtimes/README $(RUNTIMESDIR)
+-	@echo "Generate Coq files by preprocessing context files:"
+-	$(MAKE) -C include generate
+-	$(CP) include/src/*.ad? $(INCLUDEDIR)
+-	$(CP) include/*.gpr $(LIBDIR)
+-	$(CP) include/*.gpr.templ $(LIBDIR)
+-	$(CP) include/proof $(LIBDIR)
++	#@echo "Generate Coq files by preprocessing context files:"
++	#$(MAKE) -C include generate
++	#$(CP) include/src/*.ad? $(INCLUDEDIR)
++	#$(CP) include/*.gpr $(LIBDIR)
++	#$(CP) include/*.gpr.templ $(LIBDIR)
++	#$(CP) include/proof $(LIBDIR)
+ 
+ doc: $(DOC)
+ 
+-- 
+2.49.0
+
diff --git a/pkgs/development/ada-modules/gnatprove/0001-fix-install.patch b/pkgs/development/ada-modules/gnatprove/0001-fix-install.patch
deleted file mode 100644
index d6911fb9a56a..000000000000
--- a/pkgs/development/ada-modules/gnatprove/0001-fix-install.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 7458110cc50d91cb7833b2abd232faca52865566 Mon Sep 17 00:00:00 2001
-From: Thomas Heijligen <src@posteo.de>
-Date: Tue, 21 May 2024 22:02:09 +0000
-Subject: [PATCH] fix install
-
----
- Makefile | 10 +++++-----
- 1 file changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/Makefile b/Makefile
-index 4950b2d5cc..9d9358ad08 100644
---- a/Makefile
-+++ b/Makefile
-@@ -106,11 +106,11 @@ install:
- 	$(CP) share/spark/theories/*why $(THEORIESDIR)
- 	$(CP) share/spark/theories/*mlw $(THEORIESDIR)
- 	$(CP) share/spark/runtimes/README $(RUNTIMESDIR)
--	@echo "Generate Coq files by preprocessing context files:"
--	$(MAKE) -C include generate
--	$(CP) include/src/*.ad? $(INCLUDEDIR)
--	$(CP) include/*.gpr $(LIBDIR)
--	$(CP) include/proof $(LIBDIR)
-+	#@echo "Generate Coq files by preprocessing context files:"
-+	#$(MAKE) -C include generate
-+	#$(CP) include/src/*.ad? $(INCLUDEDIR)
-+	#$(CP) include/*.gpr $(LIBDIR)
-+	#$(CP) include/proof $(LIBDIR)
- 
- doc: $(DOC)
- 
--- 
-2.44.0
-
diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
index 1f0a82871ea0..cd835b0e5e59 100644
--- a/pkgs/development/ada-modules/gnatprove/default.nix
+++ b/pkgs/development/ada-modules/gnatprove/default.nix
@@ -29,6 +29,10 @@ let
         };
       });
 
+  # TODO:
+  # Build why3 (github.com/AdaCore/why3) as separate package and not as submodule.
+  # The relevant tags on why3 may get changed without the submodule pointer being updated.
+
   fetchSpark2014 =
     { rev, hash }:
     fetchFromGitHub {
@@ -64,7 +68,7 @@ let
       };
       patches = [
         # Disable Coq related targets which are missing in the fsf-14 branch
-        ./0001-fix-install.patch
+        ./0001-fix-install-fsf-14.patch
 
         # Suppress warnings on aarch64: https://github.com/AdaCore/spark2014/issues/54
         ./0002-mute-aarch64-warnings.patch
@@ -74,6 +78,17 @@ let
       ];
       commit_date = "2024-01-11";
     };
+    "15" = {
+      src = fetchSpark2014 {
+        rev = "22bf1510e0829ba74f9d8d686badb65c7365ee91";
+        hash = "sha256-KjAWMgMT3Tp/s/DQ20ZZajty9Zrv8aPFocwgv5LkjSw=";
+      };
+      patches = [
+        # Disable Coq related targets which are missing in the fsf-15 branch
+        ./0001-fix-install-fsf-15.patch
+      ];
+      commit_date = "2025-06-10";
+    };
   };
 
   thisSpark =
@@ -118,6 +133,9 @@ stdenv.mkDerivation {
   ])
   ++ (lib.optionals (gnat_version == "14") [
     gpr2_24_2_next
+  ])
+  ++ (lib.optionals (gnat_version == "15") [
+    gpr2
   ]);
 
   propagatedBuildInputs = [
