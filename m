From: "siph" <dawkins.chris.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] diesel-cli-ext: migrate to by-name
Date: Mon, 23 Oct 2023 19:08:16 +0000
Message-ID: <263007.patch.0013e65cc00c@nixpkgs.nixlore.dev>
In-Reply-To: <263007@nixpkgs.nixlore.dev>
References: <263007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263007/commits/0013e65cc00c55d481b563afae53ba0b1a930b17
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diesel-cli-ext/package.nix    | 24 +++++++++++++++++++
 .../tools/diesel-cli-ext/default.nix          | 24 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 24 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/di/diesel-cli-ext/package.nix
 delete mode 100644 pkgs/development/tools/diesel-cli-ext/default.nix

diff --git a/pkgs/by-name/di/diesel-cli-ext/package.nix b/pkgs/by-name/di/diesel-cli-ext/package.nix
new file mode 100644
index 000000000000..3e784090398b
--- /dev/null
+++ b/pkgs/by-name/di/diesel-cli-ext/package.nix
@@ -0,0 +1,24 @@
+{ lib
+, rustPlatform
+, fetchCrate
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "diesel-cli-ext";
+  version = "0.3.13";
+
+  src = fetchCrate {
+    pname = "diesel_cli_ext";
+    inherit version;
+    hash = "sha256-5AIzMxEcxL/vYWx3D/meA///Zo+1210HUMEE4dFBhkc=";
+  };
+
+  cargoHash = "sha256-Ya7RL3TuQjKkEkggK/ANChtVZRuTaooM+lE3KBZnvYU=";
+
+  meta = with lib; {
+    description = "Provides different tools for projects using the diesel_cli";
+    homepage = "https://crates.io/crates/diesel_cli_ext";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ siph ];
+  };
+}
diff --git a/pkgs/development/tools/diesel-cli-ext/default.nix b/pkgs/development/tools/diesel-cli-ext/default.nix
deleted file mode 100644
index 3e784090398b..000000000000
--- a/pkgs/development/tools/diesel-cli-ext/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib
-, rustPlatform
-, fetchCrate
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "diesel-cli-ext";
-  version = "0.3.13";
-
-  src = fetchCrate {
-    pname = "diesel_cli_ext";
-    inherit version;
-    hash = "sha256-5AIzMxEcxL/vYWx3D/meA///Zo+1210HUMEE4dFBhkc=";
-  };
-
-  cargoHash = "sha256-Ya7RL3TuQjKkEkggK/ANChtVZRuTaooM+lE3KBZnvYU=";
-
-  meta = with lib; {
-    description = "Provides different tools for projects using the diesel_cli";
-    homepage = "https://crates.io/crates/diesel_cli_ext";
-    license = with licenses; [ asl20 mit ];
-    maintainers = with maintainers; [ siph ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdcbe115f01f..480bb3d6462e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5043,8 +5043,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  diesel-cli-ext = callPackage ../development/tools/diesel-cli-ext { };
-
   refinery-cli = callPackage ../development/tools/refinery-cli { };
 
   digitemp = callPackage ../tools/misc/digitemp { };
