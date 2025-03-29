From: "{new_user_name}" <aquilaafuadajo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpsd: force runtime directory to /run
Date: Sat, 29 Mar 2025 14:13:12 +0000
Message-ID: <394331.patch.761f9c6eed10@nixpkgs.nixlore.dev>
In-Reply-To: <394331@nixpkgs.nixlore.dev>
References: <394331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394331/commits/761f9c6eed100908beb63373bf350a8e9c4a2628
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the conditional in SConscript to always set rundir to /run for reproducible builds.
---
 pkgs/by-name/gp/gpsd/package.nix                   |  1 +
 pkgs/by-name/gp/gpsd/sconstrict-rundir-fixes.patch | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpsd/sconstrict-rundir-fixes.patch

diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index adcde9cc1d97..553f2780c448 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./sconstruct-env-fixes.patch
+    ./sconstrict-rundir-fixes.patch
 
     # fix build with Python 3.12
     (fetchpatch {
diff --git a/pkgs/by-name/gp/gpsd/sconstrict-rundir-fixes.patch b/pkgs/by-name/gp/gpsd/sconstrict-rundir-fixes.patch
new file mode 100644
index 000000000000..e7b939fc5c4f
--- /dev/null
+++ b/pkgs/by-name/gp/gpsd/sconstrict-rundir-fixes.patch
@@ -0,0 +1,13 @@
+diff -Naur gpsd-3.25.orig/SConscript gpsd-3.25/SConscript
+--- gpsd-3.25.orig/SConscript	2025-03-29 13:33:34
++++ gpsd-3.25/SConscript	2025-03-29 13:34:24
+@@ -398,11 +398,7 @@
+ else:
+     def_group = "dialout"
+
+-# darwin and BSDs do not have /run, maybe others.
+-if os.path.exists("/run"):
+-    rundir = "/run"
+-else:
+-    rundir = "/var/run"
++rundir = "/run"
