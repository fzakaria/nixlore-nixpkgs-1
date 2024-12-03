From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-spellcheck: move to pkgs/by-name (#356513)
Date: Tue, 03 Dec 2024 05:59:16 +0000
Message-ID: <361331.patch.298b9074febb@nixpkgs.nixlore.dev>
In-Reply-To: <361331@nixpkgs.nixlore.dev>
References: <361331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361331/commits/298b9074febb9fffec3b47f5aab1a0d431a9d96e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afd9ca8bf0e032c3f364027e404b62d022fd72ce)
---
 pkgs/by-name/ca/cargo-spellcheck/package.nix  | 39 ++++++++++++++++++
 .../tools/rust/cargo-spellcheck/default.nix   | 40 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 39 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-spellcheck/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-spellcheck/default.nix

diff --git a/pkgs/by-name/ca/cargo-spellcheck/package.nix b/pkgs/by-name/ca/cargo-spellcheck/package.nix
new file mode 100644
index 000000000000..1ac4ec1265f9
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-spellcheck/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, stdenv
+, apple-sdk_11
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-spellcheck";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "drahnr";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-NrtPV2bd9BuA1nnniIcth85gJQmFGy9LHdajqmW8j4Q=";
+  };
+
+  cargoHash = "sha256-mxx4G77ldPfVorNa1LGTcA0Idwmrcl8S/ze+UUoLHhI=";
+
+  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
+
+  preCheck = "HOME=$(mktemp -d)";
+
+  checkFlags = [
+    "--skip checker::hunspell::tests::hunspell_binding_is_sane"
+  ];
+
+  meta = with lib; {
+    description = "Checks rust documentation for spelling and grammar mistakes";
+    mainProgram = "cargo-spellcheck";
+    homepage = "https://github.com/drahnr/cargo-spellcheck";
+    changelog = "https://github.com/drahnr/cargo-spellcheck/blob/v${version}/CHANGELOG.md";
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ newam matthiasbeyer ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-spellcheck/default.nix b/pkgs/development/tools/rust/cargo-spellcheck/default.nix
deleted file mode 100644
index 6d6bfa5ae258..000000000000
--- a/pkgs/development/tools/rust/cargo-spellcheck/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, Security
-, SystemConfiguration
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-spellcheck";
-  version = "0.14.0";
-
-  src = fetchFromGitHub {
-    owner = "drahnr";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-NrtPV2bd9BuA1nnniIcth85gJQmFGy9LHdajqmW8j4Q=";
-  };
-
-  cargoHash = "sha256-mxx4G77ldPfVorNa1LGTcA0Idwmrcl8S/ze+UUoLHhI=";
-
-  nativeBuildInputs = [ rustPlatform.bindgenHook ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security SystemConfiguration ];
-
-  preCheck = "HOME=$(mktemp -d)";
-
-  checkFlags = [
-    "--skip checker::hunspell::tests::hunspell_binding_is_sane"
-  ];
-
-  meta = with lib; {
-    description = "Checks rust documentation for spelling and grammar mistakes";
-    mainProgram = "cargo-spellcheck";
-    homepage = "https://github.com/drahnr/cargo-spellcheck";
-    changelog = "https://github.com/drahnr/cargo-spellcheck/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ newam matthiasbeyer ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6f5e90a3265..446795350886 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7025,9 +7025,6 @@ with pkgs;
   cargo-rdme = callPackage ../by-name/ca/cargo-rdme/package.nix {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
-  cargo-spellcheck = callPackage ../development/tools/rust/cargo-spellcheck {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-  };
   cargo-udeps = callPackage ../development/tools/rust/cargo-udeps {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
   };
