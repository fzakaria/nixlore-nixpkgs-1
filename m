From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu74: init at 74.2
Date: Sun, 18 Feb 2024 17:10:33 +0000
Message-ID: <289783.patch.977105bdc726@nixpkgs.nixlore.dev>
In-Reply-To: <289783@nixpkgs.nixlore.dev>
References: <289783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289783/commits/977105bdc726f9090041b9c6feb8b2f1b75be238
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://icu.unicode.org/download/74
---
 pkgs/development/libraries/icu/74.nix | 4 ++++
 pkgs/top-level/all-packages.nix       | 3 +++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/development/libraries/icu/74.nix

diff --git a/pkgs/development/libraries/icu/74.nix b/pkgs/development/libraries/icu/74.nix
new file mode 100644
index 000000000000..b509648f0d66
--- /dev/null
+++ b/pkgs/development/libraries/icu/74.nix
@@ -0,0 +1,4 @@
+import ./base.nix {
+  version = "74.2";
+  sha256 = "sha256-aNsIIhKpbW9T411g9H04uWLp+dIHp0z6x4Apro/14Iw=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 330693bee7e6..d2879c9c9f97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21996,6 +21996,9 @@ with pkgs;
   icu73 = callPackage ../development/libraries/icu/73.nix ({
     nativeBuildRoot = buildPackages.icu72.override { buildRootOnly = true; };
   });
+  icu74 = callPackage ../development/libraries/icu/74.nix ({
+    nativeBuildRoot = buildPackages.icu74.override { buildRootOnly = true; };
+  });
 
   icu = icu73;
 
