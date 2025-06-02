From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lttng-ust: improve pkg-config support
Date: Mon, 02 Jun 2025 17:05:06 +0000
Message-ID: <413294.patch.c9b33290bbe3@nixpkgs.nixlore.dev>
In-Reply-To: <413294@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294/commits/c9b33290bbe33e0362ae9a88ea9ac4d75779be75
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/lttng-ust/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/lt/lttng-ust/package.nix b/pkgs/by-name/lt/lttng-ust/package.nix
index 689c71cbb601..2568630c2d8e 100644
--- a/pkgs/by-name/lt/lttng-ust/package.nix
+++ b/pkgs/by-name/lt/lttng-ust/package.nix
@@ -6,6 +6,7 @@
   liburcu,
   numactl,
   python3,
+  testers,
 }:
 
 # NOTE:
@@ -54,6 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "LTTng Userspace Tracer libraries";
     mainProgram = "lttng-gen-tp";
@@ -65,6 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
       mit
     ];
     platforms = lib.intersectLists lib.platforms.linux liburcu.meta.platforms;
+    pkgConfigModules = [
+      "lttng-ust-ctl"
+      "lttng-ust"
+    ];
     maintainers = [ lib.maintainers.bjornfor ];
   };
 })
