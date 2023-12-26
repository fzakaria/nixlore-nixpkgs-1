From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] linuxPackages.systemtap: smaller sysroot
Date: Tue, 26 Dec 2023 03:49:51 +0000
Message-ID: <276840.patch.3ba3761c24f8@nixpkgs.nixlore.dev>
In-Reply-To: <276840@nixpkgs.nixlore.dev>
References: <276840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276840/commits/3ba3761c24f84d618c18fc047b92bcb70e86f961
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/profiling/systemtap/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
index f8b7fadf0250..6f6eae304482 100644
--- a/pkgs/development/tools/profiling/systemtap/default.nix
+++ b/pkgs/development/tools/profiling/systemtap/default.nix
@@ -23,13 +23,10 @@ let
   };
 
   ## symlink farm for --sysroot flag
-  sysroot = runCommand "systemtap-sysroot-${kernel.version}" {
-    modulePath = "lib/modules/${kernel.version}";
-  } ''
-    mkdir -p $out/$modulePath $out/boot
-    cp -s ${kernel.dev}/vmlinux $out
-    cp -s ${kernel}/System.map $out/boot/System.map-${kernel.version}
-    cp -Rs ${kernel.dev}/$modulePath/* ${kernel}/$modulePath/* $out/$modulePath
+  sysroot = runCommand "systemtap-sysroot-${kernel.version}" { } ''
+    mkdir -p $out/boot
+    ln -s ${kernel.dev}/vmlinux ${kernel.dev}/lib $out
+    ln -s ${kernel}/System.map $out/boot/System.map-${kernel.version}
   '';
 
   pypkgs = with python3.pkgs; makePythonPath [ pyparsing ];
