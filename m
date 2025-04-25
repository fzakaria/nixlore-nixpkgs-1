From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/73] moon: move to by-name
Date: Fri, 25 Apr 2025 18:55:14 +0000
Message-ID: <401842.patch.6ef24f9e900d@nixpkgs.nixlore.dev>
In-Reply-To: <401842@nixpkgs.nixlore.dev>
References: <401842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401842/commits/6ef24f9e900d0b9d55119fc15f091fd95ff0d72c
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moon/package.nix              | 48 +++++++++++++++++++
 .../tools/build-managers/moon/default.nix     | 48 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/mo/moon/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/moon/default.nix

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
new file mode 100644
index 000000000000..8e5f78af5ee1
--- /dev/null
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "moon";
+  version = "1.35.0";
+
+  src = fetchFromGitHub {
+    owner = "moonrepo";
+    repo = "moon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pUHmkO+OB29njWY3KGUVikRQ7gb3Jf3ht7RohHHFu14=";
+  };
+
+  cargoHash = "sha256-5bj3K7OoeJfb17OD7jLi5/7Y6j8Q8DA0oH4J+ahLz2U=";
+
+  env = {
+    RUSTFLAGS = "-C strip=symbols";
+    OPENSSL_NO_VENDOR = 1;
+  };
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ pkg-config ];
+
+  # Some tests fail, because test using internet connection and install NodeJS by example
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Task runner and repo management tool for the web ecosystem, written in Rust";
+    mainProgram = "moon";
+    homepage = "https://github.com/moonrepo/moon";
+    changelog = "https://github.com/moonrepo/moon/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ flemzord ];
+  };
+})
diff --git a/pkgs/development/tools/build-managers/moon/default.nix b/pkgs/development/tools/build-managers/moon/default.nix
deleted file mode 100644
index 8e5f78af5ee1..000000000000
--- a/pkgs/development/tools/build-managers/moon/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  openssl,
-  pkg-config,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "moon";
-  version = "1.35.0";
-
-  src = fetchFromGitHub {
-    owner = "moonrepo";
-    repo = "moon";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-pUHmkO+OB29njWY3KGUVikRQ7gb3Jf3ht7RohHHFu14=";
-  };
-
-  cargoHash = "sha256-5bj3K7OoeJfb17OD7jLi5/7Y6j8Q8DA0oH4J+ahLz2U=";
-
-  env = {
-    RUSTFLAGS = "-C strip=symbols";
-    OPENSSL_NO_VENDOR = 1;
-  };
-
-  buildInputs = [ openssl ];
-  nativeBuildInputs = [ pkg-config ];
-
-  # Some tests fail, because test using internet connection and install NodeJS by example
-  doCheck = false;
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Task runner and repo management tool for the web ecosystem, written in Rust";
-    mainProgram = "moon";
-    homepage = "https://github.com/moonrepo/moon";
-    changelog = "https://github.com/moonrepo/moon/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ flemzord ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 548a6291147d..0eb0e1a781bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8516,8 +8516,6 @@ with pkgs;
     '';
   };
 
-  moon = callPackage ../development/tools/build-managers/moon/default.nix { };
-
   mopsa = ocamlPackages.mopsa.bin;
 
   haskell-ci =
