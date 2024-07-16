From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.kirigami: hack to propagate qqc2-desktop-style
Date: Tue, 16 Jul 2024 13:41:12 +0000
Message-ID: <327657.patch.8f07f00e8fea@nixpkgs.nixlore.dev>
In-Reply-To: <327657@nixpkgs.nixlore.dev>
References: <327657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327657/commits/8f07f00e8feaf94639c088791e44f857d36a57d5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kirigami/default.nix      | 30 +++++++++++++++----
 .../frameworks/qqc2-desktop-style/default.nix |  5 +++-
 2 files changed, 29 insertions(+), 6 deletions(-)

diff --git a/pkgs/kde/frameworks/kirigami/default.nix b/pkgs/kde/frameworks/kirigami/default.nix
index ee33f2e7b81c..cf82923596a0 100644
--- a/pkgs/kde/frameworks/kirigami/default.nix
+++ b/pkgs/kde/frameworks/kirigami/default.nix
@@ -1,14 +1,34 @@
 {
+  stdenv,
   mkKdeDerivation,
   qtsvg,
   qttools,
   qtdeclarative,
   qt5compat,
+  qqc2-desktop-style,
 }:
-mkKdeDerivation {
-  pname = "kirigami";
+# Kirigami has a runtime dependency on qqc2-desktop-style,
+# which has a build time dependency on Kirigami.
+# So, build qqc2-desktop-style against unwrapped Kirigami,
+# and replace all the other Kirigami with a wrapper that
+# propagates both Kirigami and qqc2-desktop-style.
+# This is a hack, but what can you do.
+let
+  unwrapped = mkKdeDerivation {
+    pname = "kirigami";
 
-  extraNativeBuildInputs = [qtsvg qttools];
-  extraBuildInputs = [qtdeclarative];
-  extraPropagatedBuildInputs = [qt5compat];
+    extraNativeBuildInputs = [qtsvg qttools];
+    extraBuildInputs = [qtdeclarative];
+    extraPropagatedBuildInputs = [qt5compat];
+  };
+in stdenv.mkDerivation {
+  pname = "kirigami-wrapped";
+  inherit (unwrapped) version;
+
+  propagatedBuildInputs = [ unwrapped qqc2-desktop-style ];
+
+  dontUnpack = true;
+  dontWrapQtApps = true;
+
+  passthru = { inherit unwrapped; };
 }
diff --git a/pkgs/kde/frameworks/qqc2-desktop-style/default.nix b/pkgs/kde/frameworks/qqc2-desktop-style/default.nix
index 3c756d9b9353..5ceb41012d66 100644
--- a/pkgs/kde/frameworks/qqc2-desktop-style/default.nix
+++ b/pkgs/kde/frameworks/qqc2-desktop-style/default.nix
@@ -2,10 +2,13 @@
   mkKdeDerivation,
   qtdeclarative,
   qttools,
+  kirigami,
 }:
 mkKdeDerivation {
   pname = "qqc2-desktop-style";
 
   extraNativeBuildInputs = [qttools];
-  extraBuildInputs = [qtdeclarative];
+  extraBuildInputs = [qtdeclarative kirigami.unwrapped];
+
+  excludeDependencies = ["kirigami"];
 }
