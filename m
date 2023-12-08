From: "Trevor Riles" <trevor@trevorriles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: fix modprobe error when mounting cephfs
Date: Fri, 08 Dec 2023 22:46:34 +0000
Message-ID: <273025.patch.108070b21e79@nixpkgs.nixlore.dev>
In-Reply-To: <273025@nixpkgs.nixlore.dev>
References: <273025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273025/commits/108070b21e79bb47e98278ec22c4c5aebed75957
X-GitHub-Login: trevorriles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes bug where the `modprobe` binary is not available in mount(8)
because of the SUID wrapper.

More info in the discource thread:
https://discourse.nixos.org/t/while-mounting-ceph-filesystem-got-a-modprobe-not-found/23465
---
 pkgs/tools/filesystems/ceph/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 241bf71985a0..087a3265087e 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -26,10 +26,12 @@
 , cryptsetup
 , cunit
 , doxygen
+, gnugrep
 , gperf
 , graphviz
 , gtest
 , icu
+, kmod
 , libcap
 , libcap_ng
 , libnl
@@ -250,9 +252,11 @@ in rec {
       ceph-python-env
       cryptsetup
       cunit
+      gnugrep
       gperf
       gtest
       icu
+      kmod
       libcap
       libnl
       libxml2
@@ -295,9 +299,9 @@ in rec {
     pythonPath = [ ceph-python-env "${placeholder "out"}/${ceph-python-env.sitePackages}" ];
 
     preConfigure =''
-      substituteInPlace src/common/module.c --replace "/sbin/modinfo"  "modinfo"
-      substituteInPlace src/common/module.c --replace "/sbin/modprobe" "modprobe"
-      substituteInPlace src/common/module.c --replace "/bin/grep" "grep"
+      substituteInPlace src/common/module.c --replace "/sbin/modinfo"  "${kmod}/bin/modinfo"
+      substituteInPlace src/common/module.c --replace "/sbin/modprobe" "${kmod}/bin/modprobe"
+      substituteInPlace src/common/module.c --replace "/bin/grep" "${gnugrep}/bin/grep"
 
       # install target needs to be in PYTHONPATH for "*.pth support" check to succeed
       # set PYTHONPATH, so the build system doesn't silently skip installing ceph-volume and others
