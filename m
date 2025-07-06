From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] system-config-printer: patch to fix build with gettext 0.25
Date: Sun, 06 Jul 2025 09:22:09 +0000
Message-ID: <422890.patch.18a0ac93b678@nixpkgs.nixlore.dev>
In-Reply-To: <422890@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890/commits/18a0ac93b678e4f90e3ae739dbe0ba872d3136c2
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/system-config-printer/default.nix    |  3 +++
 .../misc/system-config-printer/gettext-0.25.patch    | 12 ++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/tools/misc/system-config-printer/gettext-0.25.patch

diff --git a/pkgs/tools/misc/system-config-printer/default.nix b/pkgs/tools/misc/system-config-printer/default.nix
index 5bb9af4aafb3..55c9deff20d3 100644
--- a/pkgs/tools/misc/system-config-printer/default.nix
+++ b/pkgs/tools/misc/system-config-printer/default.nix
@@ -59,6 +59,9 @@ stdenv.mkDerivation rec {
 
     # switch to pep517 build tools
     ./pep517.patch
+
+    # FIXME: remove when gettext is fixed
+    ./gettext-0.25.patch
   ];
 
   buildInputs = [
diff --git a/pkgs/tools/misc/system-config-printer/gettext-0.25.patch b/pkgs/tools/misc/system-config-printer/gettext-0.25.patch
new file mode 100644
index 000000000000..fbb1508e4b41
--- /dev/null
+++ b/pkgs/tools/misc/system-config-printer/gettext-0.25.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile.am b/Makefile.am
+index 9993ca0d..678fa629 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -1,5 +1,7 @@
+ SUBDIRS=. po
+ 
++ACLOCAL_AMFLAGS = -I m4
++
+ EXPORT_MODULES=					\
+ 	cupshelpers/__init__.py			\
+ 	cupshelpers/cupshelpers.py		\
