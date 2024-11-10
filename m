From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] dprint: move to pkgs/by-name
Date: Sun, 10 Nov 2024 12:05:42 +0000
Message-ID: <354977.patch.435da03a6e6e@nixpkgs.nixlore.dev>
In-Reply-To: <354977@nixpkgs.nixlore.dev>
References: <354977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354977/commits/435da03a6e6e374a60dcb6f633a617c2666603b6
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/fbafd4f6751c961b36f8d4ff6b13cd2d163622bf/pkgs/by-name/README.md?plain=1#L79-L114
---
 pkgs/by-name/dp/dprint/package.nix        | 52 +++++++++++++++++++++++
 pkgs/development/tools/dprint/default.nix | 52 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/dp/dprint/package.nix
 delete mode 100644 pkgs/development/tools/dprint/default.nix

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
new file mode 100644
index 000000000000..5cf6abe3633c
--- /dev/null
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchCrate,
+  rustPlatform,
+  testers,
+  nix-update-script,
+  dprint,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dprint";
+  version = "0.47.6";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-7tGzSFp7Dnu27L65mqFd7hzeFFDfe1xJ6cMul3hGyJs=";
+  };
+
+  cargoHash = "sha256-y3tV3X7YMOUGBn2hCmxsUUc9QQleKEioTIw7SGoBvSQ=";
+
+  # Tests fail because they expect a test WASM plugin. Tests already run for
+  # every commit upstream on GitHub Actions
+  doCheck = false;
+
+  passthru = {
+    tests.version = testers.testVersion {
+      inherit version;
+
+      package = dprint;
+      command = ''
+        DPRINT_CACHE_DIR="$(mktemp --directory)" dprint --version
+      '';
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Code formatting platform written in Rust";
+    longDescription = ''
+      dprint is a pluggable and configurable code formatting platform written in Rust.
+      It offers multiple WASM plugins to support various languages. It's written in
+      Rust, so it’s small, fast, and portable.
+    '';
+    changelog = "https://github.com/dprint/dprint/releases/tag/${version}";
+    homepage = "https://dprint.dev";
+    license = licenses.mit;
+    maintainers = with maintainers; [ khushraj ];
+    mainProgram = "dprint";
+  };
+}
diff --git a/pkgs/development/tools/dprint/default.nix b/pkgs/development/tools/dprint/default.nix
deleted file mode 100644
index 5cf6abe3633c..000000000000
--- a/pkgs/development/tools/dprint/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchCrate,
-  rustPlatform,
-  testers,
-  nix-update-script,
-  dprint,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "dprint";
-  version = "0.47.6";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-7tGzSFp7Dnu27L65mqFd7hzeFFDfe1xJ6cMul3hGyJs=";
-  };
-
-  cargoHash = "sha256-y3tV3X7YMOUGBn2hCmxsUUc9QQleKEioTIw7SGoBvSQ=";
-
-  # Tests fail because they expect a test WASM plugin. Tests already run for
-  # every commit upstream on GitHub Actions
-  doCheck = false;
-
-  passthru = {
-    tests.version = testers.testVersion {
-      inherit version;
-
-      package = dprint;
-      command = ''
-        DPRINT_CACHE_DIR="$(mktemp --directory)" dprint --version
-      '';
-    };
-
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Code formatting platform written in Rust";
-    longDescription = ''
-      dprint is a pluggable and configurable code formatting platform written in Rust.
-      It offers multiple WASM plugins to support various languages. It's written in
-      Rust, so it’s small, fast, and portable.
-    '';
-    changelog = "https://github.com/dprint/dprint/releases/tag/${version}";
-    homepage = "https://dprint.dev";
-    license = licenses.mit;
-    maintainers = with maintainers; [ khushraj ];
-    mainProgram = "dprint";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6323a2b13be..99a230410aaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8231,8 +8231,6 @@ with pkgs;
 
   dbt = with python3Packages; toPythonApplication dbt-core;
 
-  dprint = callPackage ../development/tools/dprint { };
-
   devbox = callPackage ../development/tools/devbox { buildGoModule = buildGo123Module; };
 
   libcxx = llvmPackages.libcxx;
