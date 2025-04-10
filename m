From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amber: Migrate to by-name
Date: Thu, 10 Apr 2025 21:35:48 +0000
Message-ID: <397814.patch.9bb6f8b3e736@nixpkgs.nixlore.dev>
In-Reply-To: <397814@nixpkgs.nixlore.dev>
References: <397814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397814/commits/9bb6f8b3e736147841deff869bb2a5d5898961f6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber/package.nix | 35 +++++++++++++++++++++++++++++++
 pkgs/tools/text/amber/default.nix | 35 -------------------------------
 pkgs/top-level/all-packages.nix   |  4 ----
 3 files changed, 35 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/am/amber/package.nix
 delete mode 100644 pkgs/tools/text/amber/default.nix

diff --git a/pkgs/by-name/am/amber/package.nix b/pkgs/by-name/am/amber/package.nix
new file mode 100644
index 000000000000..043e96d4d39a
--- /dev/null
+++ b/pkgs/by-name/am/amber/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  libiconv,
+  Security,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "amber";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "dalance";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-q0o2PQngbDLumck27V0bIiB35zesn55Y+MwK2GjNVWo=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-UFuWD3phcKuayQITd85Sou4ygDBMzjrR39vWrlseYJQ=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+    Security
+  ];
+
+  meta = with lib; {
+    description = "Code search-and-replace tool";
+    homepage = "https://github.com/dalance/amber";
+    license = with licenses; [ mit ];
+    maintainers = [ maintainers.bdesham ];
+  };
+}
diff --git a/pkgs/tools/text/amber/default.nix b/pkgs/tools/text/amber/default.nix
deleted file mode 100644
index 043e96d4d39a..000000000000
--- a/pkgs/tools/text/amber/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  libiconv,
-  Security,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "amber";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "dalance";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-q0o2PQngbDLumck27V0bIiB35zesn55Y+MwK2GjNVWo=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-UFuWD3phcKuayQITd85Sou4ygDBMzjrR39vWrlseYJQ=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-    Security
-  ];
-
-  meta = with lib; {
-    description = "Code search-and-replace tool";
-    homepage = "https://github.com/dalance/amber";
-    license = with licenses; [ mit ];
-    maintainers = [ maintainers.bdesham ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ed4554f61ac..b737db3d7c4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1677,10 +1677,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  amber = callPackage ../tools/text/amber {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   inherit (callPackages ../development/tools/ammonite { })
     ammonite_2_12
     ammonite_2_13
