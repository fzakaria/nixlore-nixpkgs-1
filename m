From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/all-packages.nix: add gnuStdenv
Date: Sat, 01 Feb 2025 01:56:29 +0000
Message-ID: <378409.patch.c925981622f5@nixpkgs.nixlore.dev>
In-Reply-To: <378409@nixpkgs.nixlore.dev>
References: <378409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378409/commits/c925981622f58a8faedafeaafaf6f135bfabb81f
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 609bd3827562..f111edc3875a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5839,6 +5839,15 @@ with pkgs;
       };
     }) else ccWrapper;
 
+  gnuStdenv =
+    if stdenv.cc.isGNU
+    then stdenv
+    else gccStdenv.override {
+      cc = gccStdenv.cc.override {
+        bintools = buildPackages.binutils;
+      };
+    };
+
   gccStdenv =
     if stdenv.cc.isGNU
     then stdenv
