From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-deadlinks: move to pkgs/by-name
Date: Sat, 07 Dec 2024 17:10:14 +0000
Message-ID: <362879.patch.036a9a7224d1@nixpkgs.nixlore.dev>
In-Reply-To: <362879@nixpkgs.nixlore.dev>
References: <362879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362879/commits/036a9a7224d1f742c1a678c7122e5cfac520a43e
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-deadlinks/package.nix   | 35 +++++++++++++++++++
 .../tools/rust/cargo-deadlinks/default.nix    | 35 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 35 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-deadlinks/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-deadlinks/default.nix

diff --git a/pkgs/by-name/ca/cargo-deadlinks/package.nix b/pkgs/by-name/ca/cargo-deadlinks/package.nix
new file mode 100644
index 000000000000..13cfbcced456
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-deadlinks/package.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, apple-sdk_11 }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-deadlinks";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "deadlinks";
+    repo = pname;
+    rev = version;
+    sha256 = "0s5q9aghncsk9834azn5cgnn5ms3zzyjan2rq06kaqcgzhld4cjh";
+  };
+
+  cargoHash = "sha256-Bs6WyeHBeZDWLSidoFBLaa2ZEr8oAQcr8JmHCtw34AE=";
+
+  checkFlags = [
+    # uses internet
+    "--skip non_existent_http_link --skip working_http_check"
+    # makes assumption about HTML paths that changed in rust 1.82.0
+    "--skip simple_project::it_checks_okay_project_correctly"
+    "--skip cli_args::it_passes_arguments_through_to_cargo"
+  ] ++ lib.optional (stdenv.hostPlatform.system != "x86_64-linux")
+    # assumes the target is x86_64-unknown-linux-gnu
+    "--skip simple_project::it_checks_okay_project_correctly";
+
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
+
+  meta = with lib; {
+    description = "Cargo subcommand to check rust documentation for broken links";
+    homepage = "https://github.com/deadlinks/cargo-deadlinks";
+    changelog = "https://github.com/deadlinks/cargo-deadlinks/blob/${version}/CHANGELOG.md";
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ newam matthiasbeyer ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-deadlinks/default.nix b/pkgs/development/tools/rust/cargo-deadlinks/default.nix
deleted file mode 100644
index b5e73fd9e0df..000000000000
--- a/pkgs/development/tools/rust/cargo-deadlinks/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, Security }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-deadlinks";
-  version = "0.8.1";
-
-  src = fetchFromGitHub {
-    owner = "deadlinks";
-    repo = pname;
-    rev = version;
-    sha256 = "0s5q9aghncsk9834azn5cgnn5ms3zzyjan2rq06kaqcgzhld4cjh";
-  };
-
-  cargoHash = "sha256-Bs6WyeHBeZDWLSidoFBLaa2ZEr8oAQcr8JmHCtw34AE=";
-
-  checkFlags = [
-    # uses internet
-    "--skip non_existent_http_link --skip working_http_check"
-    # makes assumption about HTML paths that changed in rust 1.82.0
-    "--skip simple_project::it_checks_okay_project_correctly"
-    "--skip cli_args::it_passes_arguments_through_to_cargo"
-  ] ++ lib.optional (stdenv.hostPlatform.system != "x86_64-linux")
-    # assumes the target is x86_64-unknown-linux-gnu
-    "--skip simple_project::it_checks_okay_project_correctly";
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-
-  meta = with lib; {
-    description = "Cargo subcommand to check rust documentation for broken links";
-    homepage = "https://github.com/deadlinks/cargo-deadlinks";
-    changelog = "https://github.com/deadlinks/cargo-deadlinks/blob/${version}/CHANGELOG.md";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ newam matthiasbeyer ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea5a92dd4be6..8563ae090d45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6867,9 +6867,6 @@ with pkgs;
   cargo-cyclonedx = callPackage ../development/tools/rust/cargo-cyclonedx {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration CoreFoundation;
   };
-  cargo-deadlinks = callPackage ../development/tools/rust/cargo-deadlinks {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
   cargo-edit = callPackage ../development/tools/rust/cargo-edit {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
