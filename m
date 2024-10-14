From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nufmt: move to by-name
Date: Mon, 14 Oct 2024 21:22:35 +0000
Message-ID: <348627.patch.9f9bd495d4fb@nixpkgs.nixlore.dev>
In-Reply-To: <348627@nixpkgs.nixlore.dev>
References: <348627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348627/commits/9f9bd495d4fbee9edf471d4831399333c80ec3bb
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufmt/package.nix        | 35 ++++++++++++++++++++++++
 pkgs/development/tools/nufmt/default.nix | 35 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/nu/nufmt/package.nix
 delete mode 100644 pkgs/development/tools/nufmt/default.nix

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
new file mode 100644
index 000000000000..75ea05cacc24
--- /dev/null
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  darwin,
+  ...
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "nufmt";
+  version = "unstable-2023-09-25";
+
+  src = fetchFromGitHub {
+    owner = "nushell";
+    repo = "nufmt";
+    rev = "796ee834c1e31ead4c5479bf2827a4339c5d61d1";
+    hash = "sha256-BwKLl8eMCrqVt9PA5SHAXxu3ypP2ePcSuljKL+wSkvw=";
+  };
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
+    with darwin.apple_sdk.frameworks;
+    [
+      IOKit
+    ]
+  );
+
+  cargoHash = "sha256-16Z20opeZpoa7h258um+grL3ktPmY4P0M/tqMTr5hYc=";
+
+  meta = {
+    description = "Nushell formatter";
+    homepage = "https://github.com/nushell/nufmt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iogamaster ];
+  };
+}
diff --git a/pkgs/development/tools/nufmt/default.nix b/pkgs/development/tools/nufmt/default.nix
deleted file mode 100644
index 54f816e281e9..000000000000
--- a/pkgs/development/tools/nufmt/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  darwin,
-  ...
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "nufmt";
-  version = "unstable-2023-09-25";
-
-  src = fetchFromGitHub {
-    owner = "nushell";
-    repo = "nufmt";
-    rev = "796ee834c1e31ead4c5479bf2827a4339c5d61d1";
-    hash = "sha256-BwKLl8eMCrqVt9PA5SHAXxu3ypP2ePcSuljKL+wSkvw=";
-  };
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
-    with darwin.apple_sdk.frameworks;
-    [
-      IOKit
-    ]
-  );
-
-  cargoHash = "sha256-16Z20opeZpoa7h258um+grL3ktPmY4P0M/tqMTr5hYc=";
-
-  meta = with lib; {
-    description = "Nushell formatter";
-    homepage = "https://github.com/nushell/nufmt";
-    license = licenses.mit;
-    maintainers = with maintainers; [ iogamaster ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 491f6c861dea..90967713f300 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38653,8 +38653,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  nufmt = callPackage ../development/tools/nufmt { };
-
   bottom = darwin.apple_sdk_11_0.callPackage ../tools/system/bottom { };
 
   cagebreak = callPackage ../applications/window-managers/cagebreak {
