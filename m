From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flip-link: move to pkgs/by-name
Date: Sat, 17 Aug 2024 16:26:55 +0000
Message-ID: <335415.patch.c5c4ebbe93a3@nixpkgs.nixlore.dev>
In-Reply-To: <335415@nixpkgs.nixlore.dev>
References: <335415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335415/commits/c5c4ebbe93a34cbbe0f35c3a84e984147f2022fc
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flip-link/package.nix        | 33 ++++++++++++++++++++
 pkgs/development/tools/flip-link/default.nix | 33 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/fl/flip-link/package.nix
 delete mode 100644 pkgs/development/tools/flip-link/default.nix

diff --git a/pkgs/by-name/fl/flip-link/package.nix b/pkgs/by-name/fl/flip-link/package.nix
new file mode 100644
index 000000000000..b4ba056ee3b4
--- /dev/null
+++ b/pkgs/by-name/fl/flip-link/package.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, libiconv }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "flip-link";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "knurling-rs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-slidPVL0LAUtmCI2rlAwfGVUmB4WRF9bHqQhdgbO2oc=";
+  };
+
+  cargoHash = "sha256-x3JnqztoLol5dNMact/qMveQuvcMTg/jqHxW0lksB7Y=";
+
+  buildInputs = lib.optional stdenv.isDarwin libiconv;
+
+  checkFlags = [
+    # requires embedded toolchains
+    "--skip should_link_example_firmware::case_1_normal"
+    "--skip should_link_example_firmware::case_2_custom_linkerscript"
+    "--skip should_verify_memory_layout"
+  ];
+
+  meta = with lib; {
+    description = "Adds zero-cost stack overflow protection to your embedded programs";
+    mainProgram = "flip-link";
+    homepage = "https://github.com/knurling-rs/flip-link";
+    changelog = "https://github.com/knurling-rs/flip-link/blob/v${version}/CHANGELOG.md";
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ FlorianFranzen newam ];
+  };
+}
diff --git a/pkgs/development/tools/flip-link/default.nix b/pkgs/development/tools/flip-link/default.nix
deleted file mode 100644
index b4ba056ee3b4..000000000000
--- a/pkgs/development/tools/flip-link/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, libiconv }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "flip-link";
-  version = "0.1.9";
-
-  src = fetchFromGitHub {
-    owner = "knurling-rs";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-slidPVL0LAUtmCI2rlAwfGVUmB4WRF9bHqQhdgbO2oc=";
-  };
-
-  cargoHash = "sha256-x3JnqztoLol5dNMact/qMveQuvcMTg/jqHxW0lksB7Y=";
-
-  buildInputs = lib.optional stdenv.isDarwin libiconv;
-
-  checkFlags = [
-    # requires embedded toolchains
-    "--skip should_link_example_firmware::case_1_normal"
-    "--skip should_link_example_firmware::case_2_custom_linkerscript"
-    "--skip should_verify_memory_layout"
-  ];
-
-  meta = with lib; {
-    description = "Adds zero-cost stack overflow protection to your embedded programs";
-    mainProgram = "flip-link";
-    homepage = "https://github.com/knurling-rs/flip-link";
-    changelog = "https://github.com/knurling-rs/flip-link/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ FlorianFranzen newam ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8dbe0527fff1..b37b57f85de0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7868,8 +7868,6 @@ with pkgs;
 
   flintlock = callPackage ../applications/virtualization/flintlock { };
 
-  flip-link = callPackage ../development/tools/flip-link { };
-
   flips = callPackage ../tools/compression/flips { };
 
   flowblade = callPackage ../applications/video/flowblade { };
