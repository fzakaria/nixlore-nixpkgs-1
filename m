From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agate: migrate to by-name
Date: Fri, 26 Jul 2024 19:52:46 +0000
Message-ID: <330253.patch.ee732eb25c5f@nixpkgs.nixlore.dev>
In-Reply-To: <330253@nixpkgs.nixlore.dev>
References: <330253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330253/commits/ee732eb25c5fd211c37f9311eaaaafe71406d497
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agate/package.nix     | 70 +++++++++++++++++++++++++++
 pkgs/servers/gemini/agate/default.nix | 70 ---------------------------
 pkgs/top-level/all-packages.nix       |  4 --
 3 files changed, 70 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/ag/agate/package.nix
 delete mode 100644 pkgs/servers/gemini/agate/default.nix

diff --git a/pkgs/by-name/ag/agate/package.nix b/pkgs/by-name/ag/agate/package.nix
new file mode 100644
index 000000000000..a15c7055cae5
--- /dev/null
+++ b/pkgs/by-name/ag/agate/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  nixosTests,
+  fetchFromGitHub,
+  rustPlatform,
+  libiconv,
+  darwin,
+  openssl,
+  pkg-config,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "agate";
+  version = "3.3.7";
+
+  src = fetchFromGitHub {
+    owner = "mbrubeck";
+    repo = "agate";
+    rev = "v${version}";
+    hash = "sha256-pNfTgkl59NTRDH+w23P49MUWzIXh5ElnJitMEYfsBnc=";
+  };
+
+  cargoHash = "sha256-RuSvweZhPWS2C2lwncxWAW2XLQN6+bAslv3p4IwQ2BA=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [
+      libiconv
+      darwin.apple_sdk.frameworks.Security
+    ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/agate --help
+    $out/bin/agate --version 2>&1 | grep "agate ${version}"
+    runHook postInstallCheck
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) agate;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/mbrubeck/agate";
+    changelog = "https://github.com/mbrubeck/agate/releases/tag/v${version}";
+    description = "Very simple server for the Gemini hypertext protocol";
+    mainProgram = "agate";
+    longDescription = ''
+      Agate is a server for the Gemini network protocol, built with the Rust
+      programming language. Agate has very few features, and can only serve
+      static files. It uses async I/O, and should be quite efficient even when
+      running on low-end hardware and serving many concurrent requests.
+    '';
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ jk ];
+  };
+}
diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
deleted file mode 100644
index 18667580a5fe..000000000000
--- a/pkgs/servers/gemini/agate/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  nixosTests,
-  fetchFromGitHub,
-  rustPlatform,
-  libiconv,
-  Security,
-  openssl,
-  pkg-config,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "agate";
-  version = "3.3.7";
-
-  src = fetchFromGitHub {
-    owner = "mbrubeck";
-    repo = "agate";
-    rev = "v${version}";
-    hash = "sha256-pNfTgkl59NTRDH+w23P49MUWzIXh5ElnJitMEYfsBnc=";
-  };
-
-  cargoHash = "sha256-RuSvweZhPWS2C2lwncxWAW2XLQN6+bAslv3p4IwQ2BA=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.isDarwin [
-      libiconv
-      Security
-    ];
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/agate --help
-    $out/bin/agate --version 2>&1 | grep "agate ${version}"
-    runHook postInstallCheck
-  '';
-
-  __darwinAllowLocalNetworking = true;
-
-  passthru = {
-    tests = {
-      inherit (nixosTests) agate;
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    homepage = "https://github.com/mbrubeck/agate";
-    changelog = "https://github.com/mbrubeck/agate/releases/tag/v${version}";
-    description = "Very simple server for the Gemini hypertext protocol";
-    mainProgram = "agate";
-    longDescription = ''
-      Agate is a server for the Gemini network protocol, built with the Rust
-      programming language. Agate has very few features, and can only serve
-      static files. It uses async I/O, and should be quite efficient even when
-      running on low-end hardware and serving many concurrent requests.
-    '';
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    maintainers = with lib.maintainers; [ jk ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a64931c538f..a531e38d4ee1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1598,10 +1598,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  agate = callPackage ../servers/gemini/agate {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   agi = callPackage ../tools/graphics/agi { };
 
   agola = callPackage ../development/tools/continuous-integration/agola { };
