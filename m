From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ethercat: fix hardcoded paths to kmod and iproute2 executables
Date: Tue, 09 Apr 2024 22:49:06 +0000
Message-ID: <302959.patch.798293f5ace1@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959/commits/798293f5ace17edf134410775825098f659286fc
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethercat/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index 31f4aed1bfb5..3574d599fb5e 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -2,6 +2,8 @@
   autoreconfHook,
   callPackage,
   git,
+  iproute2,
+  kmod,
   lib,
   systemdMinimal,
 
@@ -90,6 +92,10 @@ common.overrideAttrs (
 
     postFixup = ''
       mv $out/{share,lib,etc} $bin
+      sed -i \
+        -e 's|=/sbin|=${kmod}/bin|' \
+        -e 's|=/bin|=${iproute2}/bin|' \
+        "$bin"/bin/ethercatctl
     '';
   }
 )
