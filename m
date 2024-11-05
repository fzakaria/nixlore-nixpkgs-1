From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] asleap: move to by-name
Date: Tue, 05 Nov 2024 18:11:51 +0000
Message-ID: <353881.patch.ea8894738b98@nixpkgs.nixlore.dev>
In-Reply-To: <353881@nixpkgs.nixlore.dev>
References: <353881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353881/commits/ea8894738b988497a8e56c24b2582a30beb8d87c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67c5af53ba46f760b42bd25eeec7e512e1420b0e)
---
 pkgs/by-name/as/asleap/package.nix       | 43 ++++++++++++++++++++++++
 pkgs/tools/networking/asleap/default.nix | 43 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/as/asleap/package.nix
 delete mode 100644 pkgs/tools/networking/asleap/default.nix

diff --git a/pkgs/by-name/as/asleap/package.nix b/pkgs/by-name/as/asleap/package.nix
new file mode 100644
index 000000000000..d488537665b6
--- /dev/null
+++ b/pkgs/by-name/as/asleap/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+  libpcap,
+  libxcrypt,
+}:
+
+stdenv.mkDerivation {
+  pname = "asleap";
+  version = "unstable-2021-06-20";
+
+  src = fetchFromGitHub {
+    owner = "zackw";
+    repo = "asleap";
+    rev = "eb3bd42098cba42b65f499c9d8c73d890861b94f";
+    sha256 = "sha256-S6jS0cg9tHSfmP6VHyISkXJxczhPx3HDdxT46c+YmE8=";
+  };
+
+  buildInputs = [
+    openssl
+    libpcap
+    libxcrypt
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 asleap $out/bin/asleap
+    install -Dm755 genkeys $out/bin/genkeys
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/zackw/asleap";
+    description = "Recovers weak LEAP and PPTP passwords";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/networking/asleap/default.nix b/pkgs/tools/networking/asleap/default.nix
deleted file mode 100644
index d488537665b6..000000000000
--- a/pkgs/tools/networking/asleap/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openssl,
-  libpcap,
-  libxcrypt,
-}:
-
-stdenv.mkDerivation {
-  pname = "asleap";
-  version = "unstable-2021-06-20";
-
-  src = fetchFromGitHub {
-    owner = "zackw";
-    repo = "asleap";
-    rev = "eb3bd42098cba42b65f499c9d8c73d890861b94f";
-    sha256 = "sha256-S6jS0cg9tHSfmP6VHyISkXJxczhPx3HDdxT46c+YmE8=";
-  };
-
-  buildInputs = [
-    openssl
-    libpcap
-    libxcrypt
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 asleap $out/bin/asleap
-    install -Dm755 genkeys $out/bin/genkeys
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/zackw/asleap";
-    description = "Recovers weak LEAP and PPTP passwords";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ pyrox0 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b75d327ed76..0a80b035b180 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1697,8 +1697,6 @@ with pkgs;
 
   askalono = callPackage ../tools/misc/askalono { };
 
-  asleap = callPackage ../tools/networking/asleap { };
-
   awsbck = callPackage ../tools/backup/awsbck {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
