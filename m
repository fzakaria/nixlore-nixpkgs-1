From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] feroxbuster: refactor
Date: Fri, 28 Mar 2025 15:05:46 +0000
Message-ID: <394022.patch.3015bf6e008c@nixpkgs.nixlore.dev>
In-Reply-To: <394022@nixpkgs.nixlore.dev>
References: <394022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394022/commits/3015bf6e008c2f5644a560bd8dc1ade6f0f349b0
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- move to pkgs/by-name
---
 pkgs/by-name/fe/feroxbuster/package.nix     | 46 +++++++++++++++++
 pkgs/tools/security/feroxbuster/default.nix | 55 ---------------------
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 46 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/fe/feroxbuster/package.nix
 delete mode 100644 pkgs/tools/security/feroxbuster/default.nix

diff --git a/pkgs/by-name/fe/feroxbuster/package.nix b/pkgs/by-name/fe/feroxbuster/package.nix
new file mode 100644
index 000000000000..84d78838efbf
--- /dev/null
+++ b/pkgs/by-name/fe/feroxbuster/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "feroxbuster";
+  version = "2.11.0";
+
+  src = fetchFromGitHub {
+    owner = "epi052";
+    repo = "feroxbuster";
+    tag = "v${version}";
+    hash = "sha256-/NgGlXYMxGxpX93SJ6gWgZW21cSSZsgo/WMvRuLw+Bw=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-L5s+P9eerv+O2vBUczGmn0rUMbHQtnF8hVa22wOrTGo=";
+
+  OPENSSL_NO_VENDOR = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  # Tests require network access
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Recursive content discovery tool";
+    homepage = "https://github.com/epi052/feroxbuster";
+    changelog = "https://github.com/epi052/feroxbuster/releases/tag/v${src.tag}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+    platforms = platforms.unix;
+    mainProgram = "feroxbuster";
+  };
+}
diff --git a/pkgs/tools/security/feroxbuster/default.nix b/pkgs/tools/security/feroxbuster/default.nix
deleted file mode 100644
index 12cb7a90eafd..000000000000
--- a/pkgs/tools/security/feroxbuster/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openssl,
-  pkg-config,
-  rustPlatform,
-  Security,
-  SystemConfiguration,
-  nix-update-script,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "feroxbuster";
-  version = "2.11.0";
-
-  src = fetchFromGitHub {
-    owner = "epi052";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-/NgGlXYMxGxpX93SJ6gWgZW21cSSZsgo/WMvRuLw+Bw=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-L5s+P9eerv+O2vBUczGmn0rUMbHQtnF8hVa22wOrTGo=";
-
-  OPENSSL_NO_VENDOR = true;
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Security
-      SystemConfiguration
-    ];
-
-  # Tests require network access
-  doCheck = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Fast, simple, recursive content discovery tool";
-    homepage = "https://github.com/epi052/feroxbuster";
-    changelog = "https://github.com/epi052/feroxbuster/releases/tag/v${version}";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
-    platforms = platforms.unix;
-    mainProgram = "feroxbuster";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 174a802f54fc..2da64b69d633 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3124,10 +3124,6 @@ with pkgs;
 
   featherpad = qt5.callPackage ../applications/editors/featherpad { };
 
-  feroxbuster = callPackage ../tools/security/feroxbuster {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-  };
-
   ffsend = callPackage ../tools/misc/ffsend {
     inherit (darwin.apple_sdk.frameworks) Security AppKit;
   };
