From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whitebox-tools: Migrate to by-name
Date: Wed, 09 Apr 2025 22:24:43 +0000
Message-ID: <397505.patch.6017c9d3be28@nixpkgs.nixlore.dev>
In-Reply-To: <397505@nixpkgs.nixlore.dev>
References: <397505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397505/commits/6017c9d3be2827553286a049321a3a932f7a0d2b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gis/whitebox-tools/default.nix            | 52 -------------------
 pkgs/by-name/wh/whitebox-tools/package.nix    | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 52 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/gis/whitebox-tools/default.nix
 create mode 100644 pkgs/by-name/wh/whitebox-tools/package.nix

diff --git a/pkgs/applications/gis/whitebox-tools/default.nix b/pkgs/applications/gis/whitebox-tools/default.nix
deleted file mode 100644
index 24be5ebeb558..000000000000
--- a/pkgs/applications/gis/whitebox-tools/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  rustPlatform,
-  pkg-config,
-  fetchFromGitHub,
-  atk,
-  gtk3,
-  glib,
-  openssl,
-  Security,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "whitebox_tools";
-  version = "2.4.0";
-
-  src = fetchFromGitHub {
-    owner = "jblindsay";
-    repo = "whitebox-tools";
-    rev = "v${version}";
-    hash = "sha256-kvtfEEydwonoDux1VbAxqrF/Hf8Qh8mhprYnROGOC6g=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-yQFGuhEGgkaa5N4uUIZ/0GFzP9CsPtiFet0hUppIQzQ=";
-
-  buildInputs = [
-    atk
-    glib
-    gtk3
-    openssl
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin Security;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  doCheck = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://jblindsay.github.io/ghrg/WhiteboxTools/index.html";
-    description = "Advanced geospatial data analysis platform";
-    license = lib.licenses.mit;
-    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ mpickering ]);
-  };
-}
diff --git a/pkgs/by-name/wh/whitebox-tools/package.nix b/pkgs/by-name/wh/whitebox-tools/package.nix
new file mode 100644
index 000000000000..24be5ebeb558
--- /dev/null
+++ b/pkgs/by-name/wh/whitebox-tools/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  rustPlatform,
+  pkg-config,
+  fetchFromGitHub,
+  atk,
+  gtk3,
+  glib,
+  openssl,
+  Security,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "whitebox_tools";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "jblindsay";
+    repo = "whitebox-tools";
+    rev = "v${version}";
+    hash = "sha256-kvtfEEydwonoDux1VbAxqrF/Hf8Qh8mhprYnROGOC6g=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-yQFGuhEGgkaa5N4uUIZ/0GFzP9CsPtiFet0hUppIQzQ=";
+
+  buildInputs = [
+    atk
+    glib
+    gtk3
+    openssl
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin Security;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://jblindsay.github.io/ghrg/WhiteboxTools/index.html";
+    description = "Advanced geospatial data analysis platform";
+    license = lib.licenses.mit;
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ mpickering ]);
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99c189b702a0..8cb7519c13b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13730,10 +13730,6 @@ with pkgs;
     wxGTK = wxGTK32;
   };
 
-  whitebox-tools = callPackage ../applications/gis/whitebox-tools {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   zombietrackergps = libsForQt5.callPackage ../applications/gis/zombietrackergps { };
 
   ### APPLICATIONS
