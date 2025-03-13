From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cobalt: move to by-name
Date: Thu, 13 Mar 2025 00:25:59 +0000
Message-ID: <389398.patch.44b095831b2a@nixpkgs.nixlore.dev>
In-Reply-To: <389398@nixpkgs.nixlore.dev>
References: <389398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389398/commits/44b095831b2a5af365570a36b51532701897ab15
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/applications/misc/cobalt/default.nix | 33 -----------------------
 pkgs/by-name/co/cobalt/package.nix        | 30 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 ---
 3 files changed, 30 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/misc/cobalt/default.nix
 create mode 100644 pkgs/by-name/co/cobalt/package.nix

diff --git a/pkgs/applications/misc/cobalt/default.nix b/pkgs/applications/misc/cobalt/default.nix
deleted file mode 100644
index c90745de5fe0..000000000000
--- a/pkgs/applications/misc/cobalt/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  CoreServices,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cobalt";
-  version = "0.19.8";
-
-  src = fetchFromGitHub {
-    owner = "cobalt-org";
-    repo = "cobalt.rs";
-    rev = "v${version}";
-    sha256 = "sha256-neOJ3UqRisCcyarRIXfHyl9nAe2Wl9IXVDNwIYEQYys=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-j2xmEoMV7lVhqj4lKWA3QdEDEGUpRlZc4ikZoDQJlB8=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
-
-  meta = with lib; {
-    description = "Static site generator written in Rust";
-    homepage = "https://github.com/cobalt-org/cobalt.rs/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ethancedwards8 ];
-    platforms = platforms.unix;
-    mainProgram = "cobalt";
-  };
-}
diff --git a/pkgs/by-name/co/cobalt/package.nix b/pkgs/by-name/co/cobalt/package.nix
new file mode 100644
index 000000000000..95f82d87d229
--- /dev/null
+++ b/pkgs/by-name/co/cobalt/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cobalt";
+  version = "0.19.8";
+
+  src = fetchFromGitHub {
+    owner = "cobalt-org";
+    repo = "cobalt.rs";
+    rev = "v${version}";
+    sha256 = "sha256-neOJ3UqRisCcyarRIXfHyl9nAe2Wl9IXVDNwIYEQYys=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-j2xmEoMV7lVhqj4lKWA3QdEDEGUpRlZc4ikZoDQJlB8=";
+
+  meta = with lib; {
+    description = "Static site generator written in Rust";
+    homepage = "https://github.com/cobalt-org/cobalt.rs/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ethancedwards8 ];
+    platforms = platforms.unix;
+    mainProgram = "cobalt";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5e2a2b94421..c9df1c074ca7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2928,10 +2928,6 @@ with pkgs;
 
   cmdpack = callPackages ../tools/misc/cmdpack { };
 
-  cobalt = callPackage ../applications/misc/cobalt {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
   cocoapods = callPackage ../development/tools/cocoapods { };
 
   cocoapods-beta = lowPrio (callPackage ../development/tools/cocoapods { beta = true; });
