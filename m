From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flashmq: migrate to by-name
Date: Thu, 16 May 2024 13:13:17 +0000
Message-ID: <312199.patch.a0dcd95afee2@nixpkgs.nixlore.dev>
In-Reply-To: <312199@nixpkgs.nixlore.dev>
References: <312199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312199/commits/a0dcd95afee2d56d30053551fc176739e52927c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashmq/package.nix   | 35 +++++++++++++++++++++++++++
 pkgs/servers/mqtt/flashmq/default.nix | 35 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/fl/flashmq/package.nix
 delete mode 100644 pkgs/servers/mqtt/flashmq/default.nix

diff --git a/pkgs/by-name/fl/flashmq/package.nix b/pkgs/by-name/fl/flashmq/package.nix
new file mode 100644
index 000000000000..1b243197b8b5
--- /dev/null
+++ b/pkgs/by-name/fl/flashmq/package.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, fetchFromGitHub, cmake, installShellFiles, openssl }:
+
+stdenv.mkDerivation rec {
+  pname = "flashmq";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "halfgaar";
+    repo = "FlashMQ";
+    rev = "v${version}";
+    hash = "sha256-MoBLV39auDz5oicpX6CVvrHMifGpUozocq4E3J+8xWA=";
+  };
+
+  nativeBuildInputs = [ cmake installShellFiles ];
+
+  buildInputs = [ openssl ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 flashmq -t $out/bin
+    installManPage $src/man/*.{1,5}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Fast light-weight MQTT broker/server";
+    mainProgram = "flashmq";
+    homepage = "https://www.flashmq.org/";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/servers/mqtt/flashmq/default.nix b/pkgs/servers/mqtt/flashmq/default.nix
deleted file mode 100644
index 1b243197b8b5..000000000000
--- a/pkgs/servers/mqtt/flashmq/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, installShellFiles, openssl }:
-
-stdenv.mkDerivation rec {
-  pname = "flashmq";
-  version = "1.13.0";
-
-  src = fetchFromGitHub {
-    owner = "halfgaar";
-    repo = "FlashMQ";
-    rev = "v${version}";
-    hash = "sha256-MoBLV39auDz5oicpX6CVvrHMifGpUozocq4E3J+8xWA=";
-  };
-
-  nativeBuildInputs = [ cmake installShellFiles ];
-
-  buildInputs = [ openssl ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 flashmq -t $out/bin
-    installManPage $src/man/*.{1,5}
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Fast light-weight MQTT broker/server";
-    mainProgram = "flashmq";
-    homepage = "https://www.flashmq.org/";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0af455d8fef..345452066cb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25668,8 +25668,6 @@ with pkgs;
 
   inherit (callPackages ../servers/firebird { }) firebird_4 firebird_3 firebird_2_5 firebird;
 
-  flashmq = callPackage ../servers/mqtt/flashmq { };
-
   freeradius = callPackage ../servers/freeradius { };
 
   freshrss = callPackage ../servers/web-apps/freshrss { };
