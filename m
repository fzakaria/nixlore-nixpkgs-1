From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] routinator: convert to by-name
Date: Thu, 20 Jun 2024 19:05:37 +0000
Message-ID: <321325.patch.7850fd2a0c41@nixpkgs.nixlore.dev>
In-Reply-To: <321325@nixpkgs.nixlore.dev>
References: <321325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321325/commits/7850fd2a0c4188f13b5e5feca49a6d4f0fe3bca6
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/routinator/package.nix | 31 +++++++++++++++++++++++
 pkgs/servers/routinator/default.nix    | 35 --------------------------
 pkgs/top-level/all-packages.nix        |  4 ---
 3 files changed, 31 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/ro/routinator/package.nix
 delete mode 100644 pkgs/servers/routinator/default.nix

diff --git a/pkgs/by-name/ro/routinator/package.nix b/pkgs/by-name/ro/routinator/package.nix
new file mode 100644
index 000000000000..e7199164ddd7
--- /dev/null
+++ b/pkgs/by-name/ro/routinator/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, stdenv
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "routinator";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "NLnetLabs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-SUcAhXIPgYGFkUIgSrUJrxwWQvkkmWG/d12hv8+PQI0=";
+  };
+
+  cargoHash = "sha256-1JxAbQPCQqDVry3wGIdY4q18rzCXlJ7Dnc8LIvhkW1g=";
+
+  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Security SystemConfiguration ]);
+
+  meta = with lib; {
+    description = "RPKI Validator written in Rust";
+    homepage = "https://github.com/NLnetLabs/routinator";
+    changelog = "https://github.com/NLnetLabs/routinator/blob/v${version}/Changelog.md";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ _0x4A6F ];
+    mainProgram = "routinator";
+  };
+}
diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
deleted file mode 100644
index 16badea16908..000000000000
--- a/pkgs/servers/routinator/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, Security
-, SystemConfiguration
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "routinator";
-  version = "0.14.0";
-
-  src = fetchFromGitHub {
-    owner = "NLnetLabs";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-SUcAhXIPgYGFkUIgSrUJrxwWQvkkmWG/d12hv8+PQI0=";
-  };
-
-  cargoHash = "sha256-1JxAbQPCQqDVry3wGIdY4q18rzCXlJ7Dnc8LIvhkW1g=";
-
-  buildInputs = lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
-
-  buildNoDefaultFeatures = true;
-  buildFeatures = [ "socks" ];
-
-  meta = with lib; {
-    description = "RPKI Validator written in Rust";
-    homepage = "https://github.com/NLnetLabs/routinator";
-    changelog = "https://github.com/NLnetLabs/routinator/blob/v${version}/Changelog.md";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ _0x4A6F ];
-    mainProgram = "routinator";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 717b793fcc15..2b34e7f3ee25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6237,10 +6237,6 @@ with pkgs;
 
   routersploit = callPackage ../tools/security/routersploit { };
 
-  routinator = callPackage ../servers/routinator {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-  };
-
   rsbep = callPackage ../tools/backup/rsbep { };
 
   rsbkb = callPackage ../tools/text/rsbkb { };
