From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isl: add isl_0_23
Date: Sat, 01 Jun 2024 12:09:25 +0000
Message-ID: <316401.patch.dabb0266bc54@nixpkgs.nixlore.dev>
In-Reply-To: <316401@nixpkgs.nixlore.dev>
References: <316401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316401/commits/dabb0266bc54a98c593eadf69fd7c005ef50718d
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/0.23.0.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix           |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/libraries/isl/0.23.0.nix

diff --git a/pkgs/development/libraries/isl/0.23.0.nix b/pkgs/development/libraries/isl/0.23.0.nix
new file mode 100644
index 000000000000..f7b2ecdb0aa4
--- /dev/null
+++ b/pkgs/development/libraries/isl/0.23.0.nix
@@ -0,0 +1,11 @@
+import ./generic.nix rec {
+  version = "0.23";
+  urls = [
+    "mirror://sourceforge/libisl/isl-${version}.tar.xz"
+    "https://libisl.sourceforge.io/isl-${version}.tar.xz"
+  ];
+  sha256 = "sha256-XvxT767xUTAfTn3eOFa2aBLYFT3t4k+rF2c/gByGmPI=";
+  configureFlags = [
+    "--with-gcc-arch=generic" # don't guess -march=/mtune=
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d22bedd72eeb..ec2ac2eb6cc8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9245,6 +9245,7 @@ with pkgs;
   isl_0_14 = callPackage ../development/libraries/isl/0.14.1.nix { };
   isl_0_17 = callPackage ../development/libraries/isl/0.17.1.nix { };
   isl_0_20 = callPackage ../development/libraries/isl/0.20.0.nix { };
+  isl_0_23 = callPackage ../development/libraries/isl/0.23.0.nix { };
   isl_0_24 = callPackage ../development/libraries/isl/0.24.0.nix { };
 
   ispike = callPackage ../development/libraries/science/robotics/ispike { };
