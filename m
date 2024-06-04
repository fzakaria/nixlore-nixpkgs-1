From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openpgp-card-tools: 0.10.1 -> 0.11.0
Date: Tue, 04 Jun 2024 03:42:42 +0000
Message-ID: <317080.patch.178bc95341c6@nixpkgs.nixlore.dev>
In-Reply-To: <317080@nixpkgs.nixlore.dev>
References: <317080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317080/commits/178bc95341c6fdfc3a08ffb5633757d1eb3166d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/openpgp-card-tools/package.nix | 46 +++++++++++++++++++
 .../security/openpgp-card-tools/default.nix   | 43 -----------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 46 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/op/openpgp-card-tools/package.nix
 delete mode 100644 pkgs/tools/security/openpgp-card-tools/default.nix

diff --git a/pkgs/by-name/op/openpgp-card-tools/package.nix b/pkgs/by-name/op/openpgp-card-tools/package.nix
new file mode 100644
index 000000000000..74ac946cdc51
--- /dev/null
+++ b/pkgs/by-name/op/openpgp-card-tools/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitea
+, pkg-config
+, pcsclite
+, testers
+, openpgp-card-tools
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "openpgp-card-tools";
+  version = "0.11.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "openpgp-card";
+    repo = "openpgp-card-tools";
+    rev = "v${version}";
+    hash = "sha256-GKBli6ybMDqB105POFEocU2X/xvd56V87k6Y6BsNt18=";
+  };
+
+  cargoHash = "sha256-mLZErQhgRWDMdDC5tWjG9NCvLaSdF4A3uCdN8+QMWjU=";
+
+  nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
+
+  buildInputs = [ pcsclite ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.PCSC
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = openpgp-card-tools;
+    };
+  };
+
+  meta = with lib; {
+    description = "A tool for inspecting and configuring OpenPGP cards";
+    homepage = "https://codeberg.org/openpgp-card/openpgp-card-tools";
+    license = with licenses ;[ asl20 /* OR */ mit ];
+    maintainers = with maintainers; [ nickcao ];
+    mainProgram = "oct";
+  };
+}
diff --git a/pkgs/tools/security/openpgp-card-tools/default.nix b/pkgs/tools/security/openpgp-card-tools/default.nix
deleted file mode 100644
index 009807058661..000000000000
--- a/pkgs/tools/security/openpgp-card-tools/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitea
-, pkg-config
-, pcsclite
-, nettle
-, PCSC
-, testers
-, openpgp-card-tools
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "openpgp-card-tools";
-  version = "0.10.1";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "openpgp-card";
-    repo = "openpgp-card-tools";
-    rev = "v${version}";
-    hash = "sha256-fasu2XElGk6TB2VNFg43rpa3ZafgGZga9WojyUiXj0k=";
-  };
-
-  cargoHash = "sha256-7OauQRG8DhIoANfel45QBm3igGjmtNw9KNAwt1TL5xg=";
-
-  nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
-  buildInputs = [ pcsclite nettle ] ++ lib.optionals stdenv.isDarwin [ PCSC ];
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = openpgp-card-tools;
-    };
-  };
-
-  meta = with lib; {
-    description = "A tool for inspecting and configuring OpenPGP cards";
-    homepage = "https://codeberg.org/openpgp-card/openpgp-card-tools";
-    license = with licenses ;[ asl20 /* OR */ mit ];
-    maintainers = with maintainers; [ nickcao ];
-    mainProgram = "oct";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84826faa30c9..c148061f6ea0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23650,10 +23650,6 @@ with pkgs;
 
   openpa = callPackage ../development/libraries/openpa { };
 
-  openpgp-card-tools = callPackage ../tools/security/openpgp-card-tools {
-    inherit (darwin.apple_sdk.frameworks) PCSC;
-  };
-
   opensaml-cpp = callPackage ../development/libraries/opensaml-cpp { };
 
   openscenegraph = callPackage ../development/libraries/openscenegraph {
