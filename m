From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] linuxPackages.systemtap: provide debuginfo for tracing kernel.function
Date: Tue, 26 Dec 2023 03:49:53 +0000
Message-ID: <276840.patch.0d7077966442@nixpkgs.nixlore.dev>
In-Reply-To: <276840@nixpkgs.nixlore.dev>
References: <276840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276840/commits/0d7077966442ed5a0ecfdcaa98c4560288ffd3ea
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/profiling/systemtap/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
index 6f6eae304482..37a11b8076e1 100644
--- a/pkgs/development/tools/profiling/systemtap/default.nix
+++ b/pkgs/development/tools/profiling/systemtap/default.nix
@@ -24,8 +24,9 @@ let
 
   ## symlink farm for --sysroot flag
   sysroot = runCommand "systemtap-sysroot-${kernel.version}" { } ''
-    mkdir -p $out/boot
+    mkdir -p $out/boot $out/usr/lib/debug
     ln -s ${kernel.dev}/vmlinux ${kernel.dev}/lib $out
+    ln -s ${kernel.dev}/vmlinux $out/usr/lib/debug
     ln -s ${kernel}/System.map $out/boot/System.map-${kernel.version}
   '';
 
