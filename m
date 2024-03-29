From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbusd: migrate to by-name
Date: Fri, 29 Mar 2024 14:20:47 +0000
Message-ID: <300004.patch.854f5dbff2a4@nixpkgs.nixlore.dev>
In-Reply-To: <300004@nixpkgs.nixlore.dev>
References: <300004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300004/commits/854f5dbff2a4cc390543b6de3757dfeca87bf29c
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbusd/package.nix | 25 +++++++++++++++++++++++++
 pkgs/servers/mbusd/default.nix    | 25 -------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/mb/mbusd/package.nix
 delete mode 100644 pkgs/servers/mbusd/default.nix

diff --git a/pkgs/by-name/mb/mbusd/package.nix b/pkgs/by-name/mb/mbusd/package.nix
new file mode 100644
index 000000000000..318caea30bff
--- /dev/null
+++ b/pkgs/by-name/mb/mbusd/package.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "mbusd";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "3cky";
+    repo = "mbusd";
+    rev = "v${version}";
+    hash = "sha256-RQRSqlbPwBhw0SiNSP+euMVAwVBJo3lx0qB5gyWA+cM=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  meta = with lib; {
+    description = "Modbus TCP to Modbus RTU (RS-232/485) gateway";
+    homepage = "https://github.com/3cky/mbusd";
+    changelog = "https://github.com/3cky/mbusd/blob/v${version}/CHANGELOG.md";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+    mainProgram = "mbusd";
+  };
+}
diff --git a/pkgs/servers/mbusd/default.nix b/pkgs/servers/mbusd/default.nix
deleted file mode 100644
index 318caea30bff..000000000000
--- a/pkgs/servers/mbusd/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config }:
-
-stdenv.mkDerivation rec {
-  pname = "mbusd";
-  version = "0.5.2";
-
-  src = fetchFromGitHub {
-    owner = "3cky";
-    repo = "mbusd";
-    rev = "v${version}";
-    hash = "sha256-RQRSqlbPwBhw0SiNSP+euMVAwVBJo3lx0qB5gyWA+cM=";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config ];
-
-  meta = with lib; {
-    description = "Modbus TCP to Modbus RTU (RS-232/485) gateway";
-    homepage = "https://github.com/3cky/mbusd";
-    changelog = "https://github.com/3cky/mbusd/blob/v${version}/CHANGELOG.md";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-    mainProgram = "mbusd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a2eb37fa0ca..6ab6e113b5b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26207,8 +26207,6 @@ with pkgs;
 
   mattermost-desktop = callPackage ../applications/networking/instant-messengers/mattermost-desktop { };
 
-  mbusd = callPackage ../servers/mbusd { };
-
   memcached = callPackage ../servers/memcached { };
 
   merecat = callPackage ../servers/http/merecat { };
