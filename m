From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gleam: move to by-name
Date: Fri, 18 Apr 2025 02:32:21 +0000
Message-ID: <399635.patch.dbf960bc5c76@nixpkgs.nixlore.dev>
In-Reply-To: <399635@nixpkgs.nixlore.dev>
References: <399635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399635/commits/dbf960bc5c76c8eb342df153fffed3640a2bb069
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gleam/package.nix            | 54 ++++++++++++++++++++
 pkgs/development/compilers/gleam/default.nix | 54 --------------------
 pkgs/top-level/all-packages.nix              |  4 --
 3 files changed, 54 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/gl/gleam/package.nix
 delete mode 100644 pkgs/development/compilers/gleam/default.nix

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
new file mode 100644
index 000000000000..ac36956fd916
--- /dev/null
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  pkg-config,
+  openssl,
+  erlang_27,
+  nodejs,
+  bun,
+  deno,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gleam";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "gleam-lang";
+    repo = "gleam";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0qK9dWkKnoXbIIBMN3p5noPEke/bgC8Bjtmf6lwtyr4=";
+  };
+
+  cargoHash = "sha256-EoRu8p6cUe1li54nVUkf+3qywIsDXh4ptIVLluJ3eFs=";
+
+  nativeBuildInputs = [
+    git
+    pkg-config
+    erlang_27
+    nodejs
+    bun
+    deno
+  ];
+
+  buildInputs = [ openssl ];
+
+  checkFlags = [
+    # Makes a network request
+    "--skip=tests::echo::echo_dict"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Statically typed language for the Erlang VM";
+    mainProgram = "gleam";
+    homepage = "https://gleam.run/";
+    changelog = "https://github.com/gleam-lang/gleam/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = lib.teams.beam.members ++ [ lib.maintainers.philtaken ];
+  };
+})
diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
deleted file mode 100644
index efdd12a997d4..000000000000
--- a/pkgs/development/compilers/gleam/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  git,
-  pkg-config,
-  openssl,
-  erlang,
-  nodejs,
-  bun,
-  deno,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "gleam";
-  version = "1.10.0";
-
-  src = fetchFromGitHub {
-    owner = "gleam-lang";
-    repo = "gleam";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-0qK9dWkKnoXbIIBMN3p5noPEke/bgC8Bjtmf6lwtyr4=";
-  };
-
-  cargoHash = "sha256-EoRu8p6cUe1li54nVUkf+3qywIsDXh4ptIVLluJ3eFs=";
-
-  nativeBuildInputs = [
-    git
-    pkg-config
-    erlang
-    nodejs
-    bun
-    deno
-  ];
-
-  buildInputs = [ openssl ];
-
-  checkFlags = [
-    # Makes a network request
-    "--skip=tests::echo::echo_dict"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Statically typed language for the Erlang VM";
-    mainProgram = "gleam";
-    homepage = "https://gleam.run/";
-    changelog = "https://github.com/gleam-lang/gleam/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = lib.teams.beam.members ++ [ lib.maintainers.philtaken ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c10034cc4454..d350cbede9e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6372,10 +6372,6 @@ with pkgs;
     }
   );
 
-  gleam = callPackage ../development/compilers/gleam {
-    erlang = erlang_27;
-  };
-
   # Haskell and GHC
 
   haskell = callPackage ./haskell-packages.nix { };
