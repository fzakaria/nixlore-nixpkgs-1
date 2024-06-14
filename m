From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] magma: 2.7.2 -> 2.8.0
Date: Fri, 14 Jun 2024 03:48:23 +0000
Message-ID: <319711.patch.ea6fb3b8d500@nixpkgs.nixlore.dev>
In-Reply-To: <319711@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711/commits/ea6fb3b8d5007e58ff698e1dfff1984538a984b1
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/magma/releases.nix | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 ++++-
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/magma/releases.nix b/pkgs/development/libraries/science/math/magma/releases.nix
index 59f495d67109..d52c01f0c3f2 100644
--- a/pkgs/development/libraries/science/math/magma/releases.nix
+++ b/pkgs/development/libraries/science/math/magma/releases.nix
@@ -66,4 +66,35 @@
       "1033"
     ];
   }
+  {
+    version = "2.8.0";
+    hash = "sha256-9OXnU1B0P+V/SbYVJH2izIdeUZPMkMEbQ1VKfILMQ0g=";
+    supportedGpuTargets = [
+      "700"
+      "701"
+      "702"
+      "703"
+      "704"
+      "705"
+      "801"
+      "802"
+      "803"
+      "805"
+      "810"
+      "900"
+      "902"
+      "904"
+      "906"
+      "908"
+      "909"
+      "90c"
+      "1010"
+      "1011"
+      "1012"
+      "1030"
+      "1031"
+      "1032"
+      "1033"
+    ];
+  }
 ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae15165165ff..b4301226b476 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37983,7 +37983,12 @@ with pkgs;
 
   lie = callPackage ../applications/science/math/LiE { };
 
-  inherit (callPackage ../development/libraries/science/math/magma { }) magma magma_2_7_2 magma_2_6_2;
+  inherit (callPackage ../development/libraries/science/math/magma { })
+    magma
+    magma_2_8_0
+    magma_2_7_2
+    magma_2_6_2
+    ;
 
   magma-cuda = magma.override {
     cudaSupport = true;
