From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/39] patch options for codesign
Date: Fri, 07 Jun 2024 04:07:19 +0000
Message-ID: <317900.patch.2aab17f3b780@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/2aab17f3b7806ffc83693f44121415d30d676b0a
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix  |  1 +
 .../1.9/0001-patch-options-for-codesign.patch | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/compilers/julia/patches/1.9/0001-patch-options-for-codesign.patch

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index becbd64ea55b..31e5f8dcbc97 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -45,6 +45,7 @@ in
       hash = "sha256-YYQ7lkf9BtOymU8yd6ZN4ctaWlKX2TC4yOO8DpN0ACQ=";
       patches = [
         ./patches/1.9/0002-skip-failing-and-flaky-tests.patch
+        ./patches/1.9/0001-patch-options-for-codesign.patch
       ];
     })
     { });
diff --git a/pkgs/development/compilers/julia/patches/1.9/0001-patch-options-for-codesign.patch b/pkgs/development/compilers/julia/patches/1.9/0001-patch-options-for-codesign.patch
new file mode 100644
index 000000000000..e7a61801793b
--- /dev/null
+++ b/pkgs/development/compilers/julia/patches/1.9/0001-patch-options-for-codesign.patch
@@ -0,0 +1,23 @@
+From e6fd20b34a4674f851302424e4ca90e6edf11d67 Mon Sep 17 00:00:00 2001
+From: MilesCranmer <miles.cranmer@gmail.com>
+Date: Sun, 9 Jun 2024 23:57:23 +0100
+Subject: [PATCH] patch options for codesign
+
+---
+ contrib/codesign.sh | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/contrib/codesign.sh b/contrib/codesign.sh
+index 03866c4bb1..4d3e5a9ccc 100755
+--- a/contrib/codesign.sh
++++ b/contrib/codesign.sh
+@@ -34,5 +34,5 @@ fi
+ echo "Codesigning with identity ${MACOS_CODESIGN_IDENTITY}"
+ for f in ${MACHO_FILES}; do
+     echo "Codesigning ${f}..."
+-    codesign -s "${MACOS_CODESIGN_IDENTITY}" --option=runtime ${ENTITLEMENTS} -vvv --timestamp --deep --force "${f}"
++    codesign -s "${MACOS_CODESIGN_IDENTITY}" ${ENTITLEMENTS} --force "${f}"
+ done
+-- 
+2.39.0
+
