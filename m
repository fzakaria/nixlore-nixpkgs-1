From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bitwarden-cli: move to pkgs/by-name
Date: Sun, 25 Feb 2024 19:14:45 +0000
Message-ID: <291410.patch.0187d7e4f40e@nixpkgs.nixlore.dev>
In-Reply-To: <291410@nixpkgs.nixlore.dev>
References: <291410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291410/commits/0187d7e4f40ea2bc8c16f6826d5b4e99da534184
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 54 +++++++++++++++++++++++
 pkgs/tools/security/bitwarden/cli.nix     | 54 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 54 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/bi/bitwarden-cli/package.nix
 delete mode 100644 pkgs/tools/security/bitwarden/cli.nix

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
new file mode 100644
index 000000000000..68abb6385319
--- /dev/null
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, buildNpmPackage
+, nodejs_18
+, fetchFromGitHub
+, python3
+, darwin
+, nixosTests
+}:
+
+buildNpmPackage rec {
+  pname = "bitwarden-cli";
+  version = "2024.2.0";
+
+  src = fetchFromGitHub {
+    owner = "bitwarden";
+    repo = "clients";
+    rev = "cli-v${version}";
+    hash = "sha256-nCjcwe+7Riml/J0hAVv/t6/oHIDPhwFD5A3iQ/LNR5Y=";
+  };
+
+  nodejs = nodejs_18;
+
+  npmDepsHash = "sha256-GJl9pVwFWEg9yku9IXLcu2XMJZz+ZoQOxCf1TrW715Y=";
+
+  nativeBuildInputs = [
+    python3
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.cctools
+  ];
+
+  makeCacheWritable = true;
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  npmBuildScript = "build:prod";
+
+  npmWorkspace = "apps/cli";
+
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  passthru.tests = {
+    vaultwarden = nixosTests.vaultwarden.sqlite;
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/bitwarden/clients/releases/tag/${src.rev}";
+    description = "A secure and free password manager for all of your devices";
+    homepage = "https://bitwarden.com";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "bw";
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/tools/security/bitwarden/cli.nix b/pkgs/tools/security/bitwarden/cli.nix
deleted file mode 100644
index 68abb6385319..000000000000
--- a/pkgs/tools/security/bitwarden/cli.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, stdenv
-, buildNpmPackage
-, nodejs_18
-, fetchFromGitHub
-, python3
-, darwin
-, nixosTests
-}:
-
-buildNpmPackage rec {
-  pname = "bitwarden-cli";
-  version = "2024.2.0";
-
-  src = fetchFromGitHub {
-    owner = "bitwarden";
-    repo = "clients";
-    rev = "cli-v${version}";
-    hash = "sha256-nCjcwe+7Riml/J0hAVv/t6/oHIDPhwFD5A3iQ/LNR5Y=";
-  };
-
-  nodejs = nodejs_18;
-
-  npmDepsHash = "sha256-GJl9pVwFWEg9yku9IXLcu2XMJZz+ZoQOxCf1TrW715Y=";
-
-  nativeBuildInputs = [
-    python3
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.cctools
-  ];
-
-  makeCacheWritable = true;
-
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-  npmBuildScript = "build:prod";
-
-  npmWorkspace = "apps/cli";
-
-  npmFlags = [ "--legacy-peer-deps" ];
-
-  passthru.tests = {
-    vaultwarden = nixosTests.vaultwarden.sqlite;
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/bitwarden/clients/releases/tag/${src.rev}";
-    description = "A secure and free password manager for all of your devices";
-    homepage = "https://bitwarden.com";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "bw";
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5cdd353de596..752977f93f97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3552,8 +3552,6 @@ with pkgs;
 
   biscuit-cli = callPackage ../tools/security/biscuit-cli { };
 
-  bitwarden-cli = callPackage ../tools/security/bitwarden/cli.nix { };
-
   inherit (callPackages ../tools/security/bitwarden-directory-connector { }) bitwarden-directory-connector-cli bitwarden-directory-connector;
 
   bitwarden-menu = python3Packages.callPackage ../applications/misc/bitwarden-menu { };
