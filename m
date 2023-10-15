From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki-sync-server: init at 2.1.66
Date: Sun, 15 Oct 2023 07:14:42 +0000
Message-ID: <261166.patch.c305510073b8@nixpkgs.nixlore.dev>
In-Reply-To: <261166@nixpkgs.nixlore.dev>
References: <261166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261166/commits/c305510073b8a3b843dd7e35969c59aa18369a3c
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anki-sync-server will be used in new ankisyncd module.

anki itself was slightly modified to add its cargoLock as passthru so we
can use it for anki-sync-server as it's built from the same sources.

Link: https://github.com/NixOS/nixpkgs/pull/257692
Co-authored-by: Pavel Sobolev <paveloom@riseup.net>
Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/games/anki/default.nix     |  8 ++++++-
 pkgs/games/anki/sync-server.nix | 40 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 3 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/games/anki/sync-server.nix

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index b6b0fdd8857c..8a04d7fc3489 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -38,7 +38,7 @@ let
     fetchSubmodules = true;
   };
 
-  cargoDeps = rustPlatform.importCargoLock {
+  cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
       "fsrs-0.1.0" = "sha256-bnLmJk2aaWBdgdsiasRrDG4NiTDMCDCXotCSoc0ldlk=";
@@ -46,6 +46,7 @@ let
       "percent-encoding-iri-2.2.0" = "sha256-kCBeS1PNExyJd4jWfDfctxq6iTdAq69jtxFQgCCQ8kQ=";
     };
   };
+  cargoDeps = rustPlatform.importCargoLock cargoLock;
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
@@ -266,6 +267,11 @@ python3.pkgs.buildPythonApplication {
     )
   '';
 
+  passthru = {
+    # cargoLock is reused in anki-sync-server
+    inherit cargoLock;
+  };
+
   meta = with lib; {
     description = "Spaced repetition flashcard program";
     longDescription = ''
diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
new file mode 100644
index 000000000000..248d3f34a06a
--- /dev/null
+++ b/pkgs/games/anki/sync-server.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, rustPlatform
+, anki
+, darwin
+
+, openssl
+, pkg-config
+, protobuf
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "anki-sync-server";
+  inherit (anki) version src cargoLock;
+
+  # only build sync server
+  cargoBuildFlags = [
+    "--bin"
+    "anki-sync-server"
+  ];
+
+  nativeBuildInputs = [ protobuf pkg-config ];
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  env.PROTOC = lib.getExe protobuf;
+
+  meta = with lib; {
+    description = "Standalone official anki sync server";
+    homepage = "https://apps.ankiweb.net";
+    license = with licenses; [ agpl3Plus ];
+    maintainers = with maintainers; [ martinetd ];
+    mainProgram = "anki-sync-server";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e462c155ad60..7325b6a4ff4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37534,6 +37534,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AVKit CoreAudio;
   };
   anki-bin = callPackage ../games/anki/bin.nix { };
+  anki-sync-server = callPackage ../games/anki/sync-server.nix { };
 
   armagetronad = callPackage ../games/armagetronad { };
 
