From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustcat: move to pkgs/by-name
Date: Tue, 03 Dec 2024 09:51:56 +0000
Message-ID: <361401.patch.c2e4f3c99f4c@nixpkgs.nixlore.dev>
In-Reply-To: <361401@nixpkgs.nixlore.dev>
References: <361401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361401/commits/c2e4f3c99f4cc249040ac95ed405539035a69cce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustcat/package.nix       | 39 +++++++++++++++++++++++
 pkgs/tools/networking/rustcat/default.nix | 39 -----------------------
 pkgs/top-level/all-packages.nix           |  4 ---
 3 files changed, 39 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ru/rustcat/package.nix
 delete mode 100644 pkgs/tools/networking/rustcat/default.nix

diff --git a/pkgs/by-name/ru/rustcat/package.nix b/pkgs/by-name/ru/rustcat/package.nix
new file mode 100644
index 000000000000..d61e84588068
--- /dev/null
+++ b/pkgs/by-name/ru/rustcat/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  darwin,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rustcat";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "robiot";
+    repo = "rustcat";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/6vNFh7n6WvYerrL8m9sgUKsO2KKj7/f8xc4rzHy9Io=";
+  };
+
+  cargoHash = "sha256-wqoU9UfXDmf7KIHgFif5rZfZY8Zu0SsaMVfwTtXLzHg=";
+
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgram = [ "${placeholder "out"}/bin/rcat" ];
+
+  meta = with lib; {
+    description = "Port listener and reverse shell";
+    homepage = "https://github.com/robiot/rustcat";
+    changelog = "https://github.com/robiot/rustcat/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "rcat";
+  };
+}
diff --git a/pkgs/tools/networking/rustcat/default.nix b/pkgs/tools/networking/rustcat/default.nix
deleted file mode 100644
index 0933137335eb..000000000000
--- a/pkgs/tools/networking/rustcat/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  Security,
-  versionCheckHook,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "rustcat";
-  version = "3.0.0";
-
-  src = fetchFromGitHub {
-    owner = "robiot";
-    repo = "rustcat";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-/6vNFh7n6WvYerrL8m9sgUKsO2KKj7/f8xc4rzHy9Io=";
-  };
-
-  cargoHash = "sha256-wqoU9UfXDmf7KIHgFif5rZfZY8Zu0SsaMVfwTtXLzHg=";
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  doInstallCheck = true;
-
-  versionCheckProgram = [ "${placeholder "out"}/bin/rcat" ];
-
-  meta = with lib; {
-    description = "Port listener and reverse shell";
-    homepage = "https://github.com/robiot/rustcat";
-    changelog = "https://github.com/robiot/rustcat/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
-    mainProgram = "rcat";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6d18c1a3849..d1dc98ee7dbb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5161,10 +5161,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  rustcat = callPackage ../tools/networking/rustcat {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   rustscan = callPackage ../tools/security/rustscan {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
