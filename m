From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] arti: move to by-name
Date: Sun, 22 Sep 2024 13:22:56 +0000
Message-ID: <343720.patch.5136e375f2e7@nixpkgs.nixlore.dev>
In-Reply-To: <343720@nixpkgs.nixlore.dev>
References: <343720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343720/commits/5136e375f2e764f7d11ec87455ca05498f723af8
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the package to the new by-name structure.
---
 pkgs/by-name/ar/arti/package.nix     | 55 ++++++++++++++++++++++++++++
 pkgs/tools/security/arti/default.nix | 50 -------------------------
 pkgs/top-level/all-packages.nix      |  4 --
 3 files changed, 55 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/ar/arti/package.nix
 delete mode 100644 pkgs/tools/security/arti/default.nix

diff --git a/pkgs/by-name/ar/arti/package.nix b/pkgs/by-name/ar/arti/package.nix
new file mode 100644
index 000000000000..4e2c7495d850
--- /dev/null
+++ b/pkgs/by-name/ar/arti/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitLab
+, pkg-config
+, sqlite
+, openssl
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "arti";
+  version = "1.2.7";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.torproject.org";
+    group = "tpo";
+    owner = "core";
+    repo = "arti";
+    rev = "arti-v${version}";
+    hash = "sha256-lyko4xwTn03/Es8icOx8GIrjC4XDXvZPDYHYILw8Opo=";
+  };
+
+  cargoHash = "sha256-I45SaawWAK7iTZDFhJT4YVO439D/3NmWLp3FtFmhLC0=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+
+  buildInputs = [ sqlite ]
+    ++ lib.optionals stdenv.isLinux [ openssl ]
+    ++ lib.optionals stdenv.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        CoreServices
+      ]
+    );
+
+  cargoBuildFlags = [ "--package" "arti" ];
+
+  cargoTestFlags = [ "--package" "arti" ];
+
+  checkFlags = [
+    # problematic tests that were fixed after the release
+    "--skip=reload_cfg::test::watch_single_file"
+    "--skip=reload_cfg::test::watch_multiple"
+  ];
+
+  meta = with lib; {
+    description = "Implementation of Tor in Rust";
+    mainProgram = "arti";
+    homepage = "https://arti.torproject.org/";
+    changelog = "https://gitlab.torproject.org/tpo/core/arti/-/blob/${src.rev}/CHANGELOG.md";
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/security/arti/default.nix b/pkgs/tools/security/arti/default.nix
deleted file mode 100644
index 1e93dae95961..000000000000
--- a/pkgs/tools/security/arti/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitLab
-, pkg-config
-, sqlite
-, openssl
-, CoreServices
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "arti";
-  version = "1.2.7";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.torproject.org";
-    group = "tpo";
-    owner = "core";
-    repo = "arti";
-    rev = "arti-v${version}";
-    hash = "sha256-lyko4xwTn03/Es8icOx8GIrjC4XDXvZPDYHYILw8Opo=";
-  };
-
-  cargoHash = "sha256-I45SaawWAK7iTZDFhJT4YVO439D/3NmWLp3FtFmhLC0=";
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
-
-  buildInputs = [ sqlite ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
-
-  cargoBuildFlags = [ "--package" "arti" ];
-
-  cargoTestFlags = [ "--package" "arti" ];
-
-  checkFlags = [
-    # problematic tests that were fixed after the release
-    "--skip=reload_cfg::test::watch_single_file"
-    "--skip=reload_cfg::test::watch_multiple"
-  ];
-
-  meta = with lib; {
-    description = "Implementation of Tor in Rust";
-    mainProgram = "arti";
-    homepage = "https://arti.torproject.org/";
-    changelog = "https://gitlab.torproject.org/tpo/core/arti/-/blob/${src.rev}/CHANGELOG.md";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b79143c50a5f..22b340c16c69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -293,10 +293,6 @@ with pkgs;
 
   ares-rs = callPackage ../tools/security/ares-rs { };
 
-  arti = callPackage ../tools/security/arti {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
   asn1c = callPackage ../development/compilers/asn1c { };
 
   authz0 = callPackage ../tools/security/authz0 { };
