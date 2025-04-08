From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cocom: Migrate to by-name
Date: Tue, 08 Apr 2025 14:47:15 +0000
Message-ID: <397118.patch.40d4e3f4cb9e@nixpkgs.nixlore.dev>
In-Reply-To: <397118@nixpkgs.nixlore.dev>
References: <397118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397118/commits/40d4e3f4cb9e2c254045f16a4f6887d43a95a854
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocom/package.nix       | 31 ++++++++++++++++++++++
 pkgs/tools/networking/cocom/default.nix | 35 -------------------------
 pkgs/top-level/all-packages.nix         |  4 ---
 3 files changed, 31 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/co/cocom/package.nix
 delete mode 100644 pkgs/tools/networking/cocom/default.nix

diff --git a/pkgs/by-name/co/cocom/package.nix b/pkgs/by-name/co/cocom/package.nix
new file mode 100644
index 000000000000..0e3d79ec2d32
--- /dev/null
+++ b/pkgs/by-name/co/cocom/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cocom";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "LamdaLamdaLamda";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0sl4ivn95sr5pgw2z877gmhyfc4mk9xr457i5g2i4wqnf2jmy14j";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-kfseD0dYNC1IFAamLJee7LozGppE2mZgBMCUHJC0dP4=";
+
+  # Tests require network access
+  doCheck = false;
+
+  meta = with lib; {
+    description = "NTP client";
+    homepage = "https://github.com/LamdaLamdaLamda/cocom";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "cocom";
+  };
+}
diff --git a/pkgs/tools/networking/cocom/default.nix b/pkgs/tools/networking/cocom/default.nix
deleted file mode 100644
index 98f837cf0bba..000000000000
--- a/pkgs/tools/networking/cocom/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  Security,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cocom";
-  version = "1.1.3";
-
-  src = fetchFromGitHub {
-    owner = "LamdaLamdaLamda";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0sl4ivn95sr5pgw2z877gmhyfc4mk9xr457i5g2i4wqnf2jmy14j";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-kfseD0dYNC1IFAamLJee7LozGppE2mZgBMCUHJC0dP4=";
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-
-  # Tests require network access
-  doCheck = false;
-
-  meta = with lib; {
-    description = "NTP client";
-    homepage = "https://github.com/LamdaLamdaLamda/cocom";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ fab ];
-    mainProgram = "cocom";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f113b9da842e..7cc208fd9497 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3087,10 +3087,6 @@ with pkgs;
 
   cocoapods-beta = lowPrio (callPackage ../development/tools/cocoapods { beta = true; });
 
-  cocom = callPackage ../tools/networking/cocom {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   compass = callPackage ../development/tools/compass { };
 
   cone = callPackage ../development/compilers/cone {
