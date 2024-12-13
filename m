From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost187: init at 1.87.0
Date: Fri, 13 Dec 2024 22:18:09 +0000
Message-ID: <365042.patch.2be20ed26baf@nixpkgs.nixlore.dev>
In-Reply-To: <365042@nixpkgs.nixlore.dev>
References: <365042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365042/commits/2be20ed26bafeadb497cadb7402a113132096951
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.87.nix    | 19 +++++++++++++++++++
 pkgs/development/libraries/boost/default.nix |  1 +
 pkgs/top-level/all-packages.nix              |  1 +
 3 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/libraries/boost/1.87.nix

diff --git a/pkgs/development/libraries/boost/1.87.nix b/pkgs/development/libraries/boost/1.87.nix
new file mode 100644
index 000000000000..0e0db3418496
--- /dev/null
+++ b/pkgs/development/libraries/boost/1.87.nix
@@ -0,0 +1,19 @@
+{ callPackage, fetchurl, ... }@args:
+
+callPackage ./generic.nix (
+  args
+  // rec {
+    version = "1.87.0";
+
+    src = fetchurl {
+      urls = [
+        "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.bz2"
+        "https://boostorg.jfrog.io/artifactory/main/release/${version}/source/boost_${
+          builtins.replaceStrings [ "." ] [ "_" ] version
+        }.tar.bz2"
+      ];
+      # SHA256 from http://www.boost.org/users/history/version_1_87_0.html
+      sha256 = "af57be25cb4c4f4b413ed692fe378affb4352ea50fbe294a11ef548f4d527d89";
+    };
+  }
+)
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index 59123eb779c4..39ac38ea07fc 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -30,4 +30,5 @@ in
   boost184 = makeBoost ./1.84.nix;
   boost185 = makeBoost ./1.85.nix;
   boost186 = makeBoost ./1.86.nix;
+  boost187 = makeBoost ./1.87.nix;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0967333170e..4ed6acb9bb89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8779,6 +8779,7 @@ with pkgs;
     boost184
     boost185
     boost186
+    boost187
   ;
 
   boost = boost181;
