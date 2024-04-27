From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] findup: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:04 +0000
Message-ID: <307268.patch.a2c00486a642@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/a2c00486a642e872c1398eed14b31371860add59
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/findup/package.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/tools/misc/findup/default.nix | 30 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 +-
 3 files changed, 31 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/fi/findup/package.nix
 delete mode 100644 pkgs/tools/misc/findup/default.nix

diff --git a/pkgs/by-name/fi/findup/package.nix b/pkgs/by-name/fi/findup/package.nix
new file mode 100644
index 000000000000..7478b352529d
--- /dev/null
+++ b/pkgs/by-name/fi/findup/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, testers
+, zig
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "findup";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "booniepepper";
+    repo = "findup";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Tpyiy5oJQ04lqVEOFshFC0+90VoNILQ+N6Dd7lbuH/Q=";
+  };
+
+  nativeBuildInputs = [ zig.hook ];
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  meta = {
+    homepage = "https://github.com/booniepepper/findup";
+    description = "Search parent directories for sentinel files";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ booniepepper ];
+    mainProgram = "findup";
+  };
+})
diff --git a/pkgs/tools/misc/findup/default.nix b/pkgs/tools/misc/findup/default.nix
deleted file mode 100644
index 7478b352529d..000000000000
--- a/pkgs/tools/misc/findup/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, testers
-, zig
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "findup";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "booniepepper";
-    repo = "findup";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Tpyiy5oJQ04lqVEOFshFC0+90VoNILQ+N6Dd7lbuH/Q=";
-  };
-
-  nativeBuildInputs = [ zig.hook ];
-
-  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
-
-  meta = {
-    homepage = "https://github.com/booniepepper/findup";
-    description = "Search parent directories for sentinel files";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ booniepepper ];
-    mainProgram = "findup";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5544a057bc3..abb409ae7520 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8021,7 +8021,7 @@ with pkgs;
 
   findutils = callPackage ../tools/misc/findutils { };
 
-  findup = callPackage ../tools/misc/findup {
+  findup = callPackage ../by-name/fi/findup/package.nix {
     zig = zig_0_10;
   };
 
