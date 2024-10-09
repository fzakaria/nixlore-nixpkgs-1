From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bacon: move to pkgs/by-name
Date: Wed, 09 Oct 2024 11:13:46 +0000
Message-ID: <347463.patch.969e08575668@nixpkgs.nixlore.dev>
In-Reply-To: <347463@nixpkgs.nixlore.dev>
References: <347463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347463/commits/969e08575668cf6ad5a7d70fcb183cd637ec865a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bacon/package.nix        | 33 ++++++++++++++++++++++++
 pkgs/development/tools/bacon/default.nix | 33 ------------------------
 pkgs/top-level/all-packages.nix          |  4 ---
 3 files changed, 33 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ba/bacon/package.nix
 delete mode 100644 pkgs/development/tools/bacon/default.nix

diff --git a/pkgs/by-name/ba/bacon/package.nix b/pkgs/by-name/ba/bacon/package.nix
new file mode 100644
index 000000000000..92303370767d
--- /dev/null
+++ b/pkgs/by-name/ba/bacon/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bacon";
+  version = "2.21.0";
+
+  src = fetchFromGitHub {
+    owner = "Canop";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-WIjTFP5koNQeHiTcVxQ18eZEdHzmpBFinvfNtirG+pg=";
+  };
+
+  cargoHash = "sha256-YaVnfwf0jyZTe6B35z9Zm9247kGU/G6nu23sHg9lnAk=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+  ];
+
+  meta = with lib; {
+    description = "Background rust code checker";
+    mainProgram = "bacon";
+    homepage = "https://github.com/Canop/bacon";
+    changelog = "https://github.com/Canop/bacon/blob/v${version}/CHANGELOG.md";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ FlorianFranzen ];
+  };
+}
diff --git a/pkgs/development/tools/bacon/default.nix b/pkgs/development/tools/bacon/default.nix
deleted file mode 100644
index 42eff7fface2..000000000000
--- a/pkgs/development/tools/bacon/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, CoreServices
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "bacon";
-  version = "2.21.0";
-
-  src = fetchFromGitHub {
-    owner = "Canop";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-WIjTFP5koNQeHiTcVxQ18eZEdHzmpBFinvfNtirG+pg=";
-  };
-
-  cargoHash = "sha256-YaVnfwf0jyZTe6B35z9Zm9247kGU/G6nu23sHg9lnAk=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    CoreServices
-  ];
-
-  meta = with lib; {
-    description = "Background rust code checker";
-    mainProgram = "bacon";
-    homepage = "https://github.com/Canop/bacon";
-    changelog = "https://github.com/Canop/bacon/blob/v${version}/CHANGELOG.md";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ FlorianFranzen ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8198b782e9a9..5f2e5725137a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6081,10 +6081,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation IOKit Kerberos;
   };
 
-  bacon = callPackage ../development/tools/bacon {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
   bats = callPackage ../development/interpreters/bats { };
 
   bbe = callPackage ../tools/misc/bbe { };
